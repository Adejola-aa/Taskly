# Taskly user journeys

Working planning source for transferring into FigJam. Product decisions here are proposals unless marked as settled.

## 1.2.1 First-time user experience

### Journey

First launch → concise welcome screen → choose **Continue as a guest** or **Sign in** → Today empty state → create a first task → see it on Today.

### Decisions to carry forward

- Use one welcome screen; no multi-page onboarding tour.
- Make **Continue as a guest** the primary action and Sign in secondary.
- Do not prefill the task list with sample tasks. Use a useful empty state with a clear Add task action.
- Allow task creation with a title alone; dates, reminders, notes, tags, and priority remain optional.
- Save the task independently of notification permission. If the person requests a reminder, explain its benefit and request OS permission after the task has been persisted; denial must never block task creation.
- Make the first empty state welcoming and useful: a friendly heading, a short explanation of Today, a prominent Add task action, and a subtle illustration.
- Do not interrupt first use with account prompts.
- First success moment: the person saves a real task and sees it on Today.

## 1.2.2 Guest onboarding journey

### Goal

Let someone use Taskly’s personal task experience without creating an account, while making it clear where their guest data lives and what an account would add.

### Journey map

| Stage | Person’s action or question | Taskly response | Data / state |
| --- | --- | --- | --- |
| **Choose guest access** | Taps **Continue as a guest** on the welcome screen. | Start a local guest workspace and continue directly to Today. Do not call this a signup or require an email. | Create a local guest identity/profile and initialize the on-device data store. |
| **Reach Today** | Sees the empty state and chooses whether to add a task. | Keep Add task as the clear primary action. Do not show fabricated tasks or ask for notification permission. | Store preferences and task data locally. |
| **Create personal data** | Adds a task and optional details. May choose to add a reminder. | Persist the task first. If a reminder is requested, explain why notifications are useful and request OS permission. If denied, keep the task and explain that its reminder cannot be delivered until access is enabled. | Local database is the source of truth for a guest. Schedule reminders on device only when permission is granted. |
| **Close and reopen** | Closes Taskly, may restart the phone, and returns later. | Restore the same guest workspace and land on Today. Do not show welcome onboarding again or re-ask permissions already answered. | Keep local data and preferences in persistent storage across app and device restarts. Reconcile overdue status from task dates; retain scheduled local reminders where the OS allows. |
| **Use without connectivity** | Opens or edits tasks while offline. | Core guest actions continue to work. Do not show a blocking network error or a sync spinner for guest data. | No cloud queue is needed until the person opts into an account/sync feature. |
| **Learn about account value** | Opens Settings or chooses a backup/sync action. | Explain that an account can back up personal data and sync it across devices. Keep this prompt contextual and dismissible. | Do not upload guest data before explicit sign-in and consent. |
| **Choose to sign in** | Signs in or creates an account. | Explain what will be synced and preserve the existing guest workspace. Detailed merge and conflict behavior belongs in 1.2.7 and 1.2.8. | Link/migrate local guest data to the account without silently discarding either side. |

### Guest data and persistence

- **Application session** means whether Taskly is currently open. Closing the app ends the session.
- **Guest workspace** means the persistent, locally stored tasks, notes, tags, reminders, and preferences. Ending a session must not delete or reset it.
- **Authenticated account** means a cloud identity that can be associated with synced data after the person signs in and consents.
- Guest tasks, notes, tags, settings, and reminder preferences are stored in a persistent on-device database, not only in application memory.
- App or device restarts should restore the same guest workspace.
- Local reminders should continue to work without internet after notification permission is granted.
- Do not show a persistent warning that guest data is not backed up.
- Explain local storage when the person chooses guest access, when they open Back up & sync, and in Settings where backup status can be checked.
- Use calm, direct wording such as: “Your tasks are stored on this device. Without backup, they may be lost if you uninstall Taskly or lose your device.”
- Do not make account creation a condition for task creation, editing, reminders, notes, calendar access, or theme preferences.

### Account introduction

**Recommended trigger:** a person opens Settings and chooses **Back up & sync**, or asks to use Taskly on another device. The account benefit is concrete at that point. Include the local-storage notice here, in context.

Do not gate the first task, first reminder, or calendar. Keep guest access available after dismissing an account prompt. Account providers, data merge rules, and detailed migration screens remain for 1.2.7; cloud sync behavior remains for 1.2.8.

### Edge cases to cover in later journey detail

- Local storage initialization fails or the device is low on storage.
- Notification permission is denied, later disabled, or changed in OS settings.
- The app is removed or local app data is cleared while the person is a guest.
- A guest signs in to an account that already contains tasks.
- A person signs out after syncing has been enabled.
- Reminder times cross time zones or the device clock changes.

### Decisions still open

- Whether to offer data export or a local backup file for guests.
- Whether account sign-in supports email, Apple, Google, or another provider.
- Exact language and placement of the Settings backup/sync entry point.
- Whether guest data is preserved on device after sign-out and how account data is handled then.
- The concrete migration and duplicate-resolution behavior for 1.2.7.

## 1.2.3 Task creation and management journey

### Recommended creation pattern

Use a **quick-add bottom sheet by default**, with progressive detail:

1. The center Add control opens the labeled capture menu. Add task actions on Today and All Tasks can open the same task composer directly.
2. The first composer view asks only for a task title and has a clear Save action. Date/reminder and other fields are available as optional additions.
3. **More details** opens a full-screen task editor for notes, dates, reminders, tags, and priority. Editing a task uses this full-screen editor so there is room for keyboard and validation states.
4. On compact screens or when the keyboard is open, the quick-add sheet can expand to nearly full screen while keeping its save action reachable.

This keeps routine capture fast while leaving enough room for deliberate planning. The exact sheet height and transition should be settled in wireframes and checked on small devices.

### Fields

| Field | Requirement / rule |
| --- | --- |
| **Title** | Required; trim whitespace and reject an empty title. |
| **Notes** | Optional; task context only. Independent notes are handled in the Notes journey. |
| **Due date** | Optional. A task without one belongs in Anytime. |
| **Due time** | Optional, and only available with a due date. |
| **Reminder** | Optional and off by default. It is separate from the due date. The task must save before any OS permission request; denying permission does not discard the task. |
| **Tag** | Optional category label such as Personal, School, or Work. A tag classifies a task; it does not group project tasks or imply a hierarchy. |
| **Project** | Optional; a task can belong to a personal project or exist independently. Project is separate from tag and does not add a required step to quick capture. |
| **Priority** | Optional; a small scale such as Low, Normal, High. Do not force every task to have a priority. |

### Create and save flow

Open Add → choose Task → enter a title → optionally add details → save locally → close composer → show the task in the correct Today/All Tasks section. Save should work offline and require only a title. If a reminder was requested but OS permission is not granted, preserve the task and explain that notification delivery is unavailable until access is enabled.

### Details, editing, and completion

- Tapping the task row opens Task Details. The completion control is separate, so tapping the checkbox completes the task without opening details.
- Task Details shows title, notes, due date/time, reminder state, tag, and priority, plus actions to edit, complete, reschedule, archive, or delete.
- Edit opens the full-screen editor with the current values prefilled. Saving updates the task in place and recalculates its Today/Upcoming/Overdue placement.
- Completing a task records its completion time, moves it out of active lists, and gives immediate visual feedback with an Undo action.
- Reopening is available from Completed. The task returns to Active; if its due date has passed, it is shown as overdue.

### Archive and delete

- **Archive** removes a task from active work while keeping it recoverable in an Archived view. It is the preferred action when a task is no longer relevant but the person may want its history.
- **Delete** is destructive. Put it in the task overflow/details actions, confirm intent, and offer an immediate Undo after deletion. Exact retention/restore behavior can be decided with data-model planning.

### Journey flow

```mermaid
flowchart TD
    A[Tap Add] --> B[Choose Task]
    B --> C[Quick-add sheet: enter title]
    C --> D{Add optional details?}
    D -->|No| E[Save task locally]
    D -->|Yes| F[Open full-screen details editor]
    F --> G[Add date, reminder, notes, tag, priority]
    G --> E
    E --> H[Task appears in Today or All Tasks]
    H --> I{Reminder requested and permission missing?}
    I -->|Yes| J[Explain and request notification access]
    I -->|No| K[Continue using Taskly]
    J --> K
    H --> L[Tap row for details or checkbox to complete]
    L --> M[Edit, complete, archive, or delete]
```

The task is saved before the reminder permission flow, even if the interface continues to ask about that reminder immediately afterward.

### Project product model (added during discovery)

Projects are organizational containers for related personal tasks and are included in the MVP direction, with the full MVP scope to be revisited before implementation. A task may exist independently or belong to a project. A project is distinct from a tag: tags categorize tasks; projects group tasks around a larger responsibility or outcome. Shared/team projects remain out of scope.

- Projects are a first-class product concept. Whether they get a dedicated bottom-navigation tab is an information-architecture decision to make after the project journey is mapped.
- Keep quick task creation simple. Project assignment is optional and can be added through task details or the expanded editor.
- For the first version, a task belongs to at most one project and projects are not nested. This keeps relationships and progress calculations clear; tags can still describe other aspects of the task.
- Project name is required. Project start date and overall target date are optional. These dates describe the project's timeframe and never assign dates to its tasks.
- Individual task dates and reminders remain independent. Only an individual task's due date determines whether that task is overdue. A project past its target date can show a project-level **Past target** status without making undated tasks overdue.
- Project progress is derived from its tasks, such as “6 of 10 complete”; users do not enter a progress percentage. An empty project shows an empty state rather than a percentage.
- Opening a project shows its tasks grouped into Overdue, Upcoming, Anytime, and Completed. Tasks remain accessible in general Today and All Tasks views.
- Standalone and project notes stay deferred. Task-attached notes remain part of the task.

### Project archive and deletion

- **Archive project** removes it from active project lists but preserves the project and task relationships. Its tasks remain accessible in general task views, and the project can be restored.
- **Delete project** requires confirmation and explicitly says its tasks will be kept. On confirmation, permanently delete the project record and remove the project association from its tasks. Preserve task titles, task notes, due dates, reminders, tags, priority, and completion state.
- Completed tasks from a deleted project remain completed and available in Completed. No project deletion action deletes its contained tasks.

### Project journey to map before information architecture

Create project → optionally set start date/target date → add existing or new tasks → view derived progress and grouped task lists → archive/restore or delete project while preserving its tasks. The dedicated navigation placement and project description field remain open for the information-architecture and MVP scope decisions.

## 1.2.4 Task scheduling and reminders

### Core distinction

- A **due date** records when the person expects the task to be completed.
- A **reminder** records when the person wants Taskly to notify them.
- Neither automatically creates the other. A due task may have no reminder; a task may have a reminder without a due date.

### Proposed first-release rules

| Area | Proposed behavior |
| --- | --- |
| **Due date** | Optional. Support a date by itself; adding a specific time is optional. Date-only tasks are treated as all-day due items. |
| **Reminder** | Optional and off by default. Store a reminder time separately from the due date. Allow a reminder without a due date by asking the person to choose when to be reminded. |
| **Number of reminders** | Start with zero or one active reminder per task. Multiple reminders can be revisited if users need them; this keeps the first version predictable and reduces notification noise. |
| **Quick reminder choices** | Offer simple presets relative to a due date/time (such as at due time, earlier that day, or the day before), plus a custom date/time. For date-only due dates, let the person choose the time of day for the reminder. |
| **Rescheduling** | If a reminder is defined relative to the due date, move it with the due date. If it has an independently chosen custom time, do not silently change it; if it would now occur after the new due date, ask whether to move or remove it. |
| **Permission denied** | Save the task and reminder preference regardless. Mark the reminder as unavailable until notification access is enabled, explain this once in context, and provide a route to system settings. Do not repeatedly prompt after denial. |
| **Calendar display** | Show dated tasks in the in-app calendar. Date-only tasks appear in an all-day area; tasks with a due time appear in the agenda at that time. A reminder marker is visually distinct from the due date/time. Tasks without dates remain in Anytime and do not appear on calendar dates. |
| **Offline behavior** | Save date and reminder changes locally and schedule/cancel local notifications on device when permission is available. These operations do not require internet. Signed-in sync can reconcile changes later; its conflict behavior belongs in 1.2.8. |

### Scheduling journey

1. Add or edit a task; choose an optional due date, with time optional.
2. Separately choose whether to add a reminder. For a custom reminder, choose its own date and time; for a relative preset, confirm the calculated notification time.
3. Save the task locally before requesting notification permission.
4. If permission is granted, schedule the local notification. If denied, keep the task and requested reminder configuration, show that delivery is unavailable, and let the person continue.
5. Show the task in Today/Upcoming and the calendar according to its due date. Show the reminder time or icon separately.
6. When the task is rescheduled, recalculate a relative reminder. If a custom reminder conflicts with the new due date, ask how to handle it.
7. If a notification arrives, open the relevant task so the person can complete or reschedule it.

### Guardrails

- Do not send a notification merely because a task has a due date.
- Do not label a reminder time as the task’s due time.
- Do not block saving or editing when notifications are disabled.
- Do not create repeated overdue follow-ups automatically in this milestone; that behavior needs its own explicit decision.

### Decisions for later technical planning

- Time-zone and daylight-saving behavior for timed tasks and reminders.
- Whether the OS permits a requested notification schedule to be retained across device restarts in every supported state.
- Whether users ask for more than one reminder per task often enough to justify expanding beyond one.
- Exact relative reminder presets and whether a user-configurable default reminder time is useful for date-only tasks.

## 1.2.5 Task completion journey

### Principle

**Completing a task should feel satisfying, but never turn productivity into a competition.** Acknowledge the action without points, streak pressure, guilt, or a blocking celebration.

### Completion flow

1. The person taps the completion control in Today, All Tasks, or Task Details. The row action is separate from opening task details.
2. Taskly records the task as completed and saves a completion timestamp locally.
3. Give brief visual feedback: checkbox morph/check, subtle strike-through, then remove the row from active Today/All Tasks with a short, restrained transition. Respect reduced-motion settings; feedback must not delay the action.
4. Cancel any pending local reminder for that task.
5. Update progress summaries immediately. Completing an overdue task removes it from the overdue count and adds it to the completed count for the relevant period.
6. Offer an **Undo** action briefly after completion. Undo restores the task to its previous active state, clears the just-recorded completion timestamp, and restores any applicable reminder schedule.

### Where completed tasks go

- Completed tasks leave Today and the default Active list after the completion feedback.
- They remain available from a **Completed** filter in All Tasks, with completion date visible.
- Completion is distinct from archive: completion records finished work; archive removes work that is no longer relevant from active views.

### Reopening a task

- From Completed or Task Details, the person can choose **Reopen**.
- The task returns to Active and its current completion timestamp is cleared.
- Its due date is preserved. If that date has passed, it returns to the overdue group.
- Reopening reduces the completed-task count and updates overdue counts as appropriate. If reopening restores an old reminder that is no longer valid or permission is unavailable, show the reminder state and let the person choose what to do.

### Progress summaries

- Use descriptive counts such as completed this week and overdue tasks.
- Do not show streaks, rankings, badges, productivity scores, or comparative language.
- A reopened task is not counted as currently completed. An accidental completion reversed through Undo is removed from the completion count.
- Keep progress feedback secondary to the person’s remaining work.

### Offline and notification behavior

- Completion and undo are saved locally and work offline.
- Cancel or restore local reminders on the device as the completion state changes.
- If signed-in sync is later added, queue the local state change for synchronization; sync conflict behavior belongs in 1.2.8.

### Interaction detail to refine in wireframes

- Use a short, subtle checkbox morph and row dismissal; no full-screen success state.
- Provide a brief Undo message that remains reachable and does not cover the next task.
- Avoid haptics as a required signal; if added, keep them subtle and respect device settings.

## 1.2.6 Overdue task and accountability journey

### Principle

**Taskly should help people recover control of their responsibilities, not make them feel guilty for falling behind.** Overdue status is useful information, not a judgment about the person.

### Detecting overdue tasks

- An active task with a due date and time becomes overdue after that time passes.
- An active task with a date but no time becomes overdue at the start of the next local calendar day.
- A task with no due date cannot become overdue.
- Completed and archived tasks are never shown as overdue.
- Calculate and display this status locally so it remains correct offline. Exact time-zone behavior is a technical decision to define later.

### Today and task details

- Show overdue tasks in a distinct **Needs attention** section near the top of Today, separate from tasks due today.
- Use calm, factual language such as “Overdue · 2 days” with a restrained status color. Do not cover the screen in warning styling.
- Keep overdue work visible until it is completed, rescheduled, archived, or deleted. Do not let snoozing a notification hide the task.
- If there are many overdue tasks, show a manageable preview and link to the full overdue list; keep the rest of Today usable.
- Opening an overdue task shows the task details and clear choices: **Complete**, **Reschedule**, **Remind me later**, and **Keep visible without another reminder**.

### Recovery actions

| Choice | Effect |
| --- | --- |
| **Complete** | Follow the completion journey: record completion, cancel pending reminders, remove from active lists, and offer Undo. |
| **Reschedule** | Choose a new due date/time. If the new due date/time is in the future, the overdue status clears and the task moves to the appropriate future section. If the chosen date/time is still in the past, it remains overdue. Relative reminders move with the due date; custom reminders follow the scheduling rules in 1.2.4. |
| **Remind me later** | Schedule one notification for a user-selected time, such as tomorrow morning. Do not change the task’s due date or status: it remains overdue and visible in Needs attention. The notification is a prompt to revisit the task. |
| **Keep visible** | Leave the task overdue and visible in Today/All Tasks without scheduling another notification. |
| **Archive** | Available from task management when the task is no longer relevant. Remove it from active and overdue views while retaining it in Archived. |

### Notifications and follow-up

- Becoming overdue changes in-app status; it does **not** automatically send a notification.
- Send only reminders the person explicitly requested. A due date is not consent to be notified.
- Do not send repeated overdue nudges or daily summaries by default in the first release.
- If a user-requested reminder is snoozed, schedule one notification at the time they chose; do not start a repeating sequence. Snoozing the notification never snoozes, hides, or reschedules the task.
- A daily or weekly overdue digest can be considered later as an explicit opt-in, after the basic flow is understood.

### Asking why a task was missed

- Do not require a reason before a person can complete, reschedule, snooze, or leave a task visible.
- Do not ask “Why didn’t you do this?” as an automatic prompt.
- If a person needs help deciding what to do next, offer an optional note or a gentle prompt such as “What would help you move this forward?” They can skip it.
- Structured blocker tracking and productivity-pattern analysis are deferred until we know users want them and can see how they help.

### Fatigue and control guardrails

- No notification on overdue transition by default.
- No repeated reminders unless the person explicitly schedules them.
- Keep reminder settings and notification permission under the person’s control.
- Make snooze, reschedule, and “keep visible” distinct: each changes a different thing.
- Use neutral wording, restrained color, and no penalty language, streak loss, or negative score.
- The flow must work offline; local overdue status and task actions do not depend on account sync.

### Overdue journey flow

```mermaid
flowchart TD
    A[Active task due date passes] --> B[Mark overdue locally]
    B --> C[Show in Needs attention on Today]
    B --> D[No automatic notification]
    C --> E[Person opens task]
    E --> F{Choose next step}
    F -->|Complete| G[Complete task; offer Undo]
    F -->|Reschedule| H[Choose new due date; future date clears overdue status]
    F -->|Remind me later| I[Schedule chosen notification; task stays overdue and visible]
    F -->|Keep visible| J[Leave task visible; suppress another prompt]
    F -->|Archive| K[Remove from active work; keep recoverable]
```

## 1.2.7 Guest-to-account conversion journey

**Status: Approved.** This section records the approved product behavior; implementation details remain subject to architecture and security planning.

### Goal

Let a guest opt into cloud backup and multi-device sync without losing, replacing, or silently uploading their local work. The account supports the person’s own Taskly data; it does not unlock shared tasks.

### Where the option appears

- Make **Back up & sync** available in Settings, with a clear **On this device** / **Guest** status.
- Offer it when the person chooses to use Taskly on another device or explicitly asks about backup.
- Do not interrupt first use or repeatedly prompt a guest based on task count or time in the app.

### Conversion journey

| Stage | Person’s action or question | Taskly response |
| --- | --- | --- |
| **Discover** | Opens Settings and selects Back up & sync. | Explain the benefit: back up personal tasks and projects, then keep them in sync across devices. State that guest data is currently stored on this device. |
| **Choose account path** | Selects Create account or Sign in. | Use the eventual authentication method; provider choice remains open. Keep the guest workspace available while authentication is in progress. |
| **Review guest data** | Sees what will be included. | Summarize active, completed, and archived task counts; active and archived project counts; and scheduled reminder counts. Include task details, project metadata and relationships, tags, schedules, reminder preferences, and completion state. Standalone notes are excluded because they are deferred. |
| **Existing account check** | Signs in to an account that already has Taskly data. | Explain what will be combined, show a summary of guest and account data, and require explicit confirmation before merging. Existing items will not be replaced or deleted. |
| **Consent and migrate** | Confirms the merge and data sync. | Transfer guest data to the account, retain the local workspace after success, show progress, and confirm when migration is verified. |
| **Continue using Taskly** | Returns to the app. | Confirm that backup/sync is enabled. Keep the local workspace usable offline; sync behavior and conflict handling are detailed in 1.2.8. |

### Preserve and merge data

- Preserve active, completed, and archived tasks and projects, not just active records. Preserve project relationships; task notes; tags; due dates; reminders; priorities; completion timestamps; and relevant preferences.
- Include Projects in the guest migration. Preserve each task’s project relationship and optional project timeframe.
- Merge equivalent tags where possible rather than creating unnecessary duplicates; preserve distinct tags.
- Migrate reminder preferences separately from OS notification schedules. Each device schedules its own local notifications when appropriate and when notification permission is available.
- Never use a destructive replace operation when an account already has data. Conversion merges guest and account data.
- Keep stable record identifiers so that retrying a partially completed migration does not import the same guest record repeatedly. Migration retries must be idempotent.
- Do not present partially transferred data as a completed migration. Mark migration complete only after transferred records have been verified.
- If account and guest records have distinct identifiers, do not automatically merge them based only on matching task titles. Similar titles may represent separate responsibilities.
- Preserve possible duplicates by default. A later review can help the person resolve likely duplicates; do not block conversion on a long duplicate-cleanup flow.
- Projects with the same name but distinct identifiers remain separate unless the person later chooses to combine them.
- Keep the local database as an available copy after migration succeeds. A failed or cancelled conversion leaves the guest workspace intact.

### Failure, cancellation, and offline states

- **User cancels before authentication:** close the flow and return to the same guest workspace; change nothing.
- **Authentication fails:** explain the error and offer retry; keep all local data and guest access.
- **Network is unavailable before sign-in:** preserve the guest workspace and allow the person to continue as a guest. Do not imply backup is active.
- **Connectivity is lost during migration:** retain the original guest workspace and migration progress; automatically resume when connectivity returns. Do not require the user to manually restart the operation.
- **Other migration error:** retain local data, clearly show that migration is incomplete, and retry/resume safely when possible. Automatically retry transient failures; provide an explicit Retry action if user intervention is needed. Do not leave partially transferred records appearing complete. Ongoing sync error handling is detailed in 1.2.8.
- **User closes Taskly during migration:** resume automatically or safely retry using stable identifiers; do not duplicate or delete records.

### Sign-out without data loss

- Signing out stops account synchronization but does not delete the cloud account or the local workspace.
- Preserve the current on-device data by default and make the local/guest state clear after sign-out.
- Removing local account data from a device, if offered for shared-device privacy, must be a separate explicit action with a clear explanation and confirmation. Never couple it silently to Sign out.
- Signing in to a different account while local data exists requires an explicit merge explanation and consent.

### Approved architectural direction

- Save changes locally first. Everyday task management does not depend on internet access.
- Treat initial guest-to-account transfer (**migration**) and ongoing local/cloud consistency (**synchronization**) as separate operations.
- Keep the local database as the central local-first workspace after migration; background sync keeps it consistent with the account when online.
- Routine synchronization should happen automatically by default. Multi-device conflict handling and sync preferences are detailed in 1.2.8.

### Example benefit copy

> Back up your tasks and projects, and keep them in sync across your devices. Your current guest data is stored on this device. You choose when to add it to an account.

### Conversion flow

```mermaid
flowchart TD
    A[Guest workspace in use] --> B[Settings: Back up & sync]
    B --> C[Explain benefits and local storage]
    C --> D{Choose}
    D -->|Create account| E[Authenticate / create account]
    D -->|Sign in| F[Authenticate existing account]
    D -->|Cancel| G[Return to unchanged guest workspace]
    E --> H[Review guest data to add]
    F --> I[Review guest and existing account data]
    H --> J[Explicit consent to sync]
    I --> J
    J --> K[Merge without replacing either workspace]
    K --> L{Migration verified?}
    L -->|Yes| M[Backup and sync enabled]
    L -->|No| N[Keep local data; show retry state]
    N --> K
```

### Decisions still open

- Authentication providers and account recovery flow.
- Whether preferences such as theme and notification settings sync or remain device-specific.
- How to identify and review likely duplicates after migration.
- When to offer local export/backup for guests.
- Exact local-data retention and removal choices after sign-out, especially on shared devices.

## 1.2.8 Cloud synchronization — initial product direction

This is a starting direction for the next journey, not the complete conflict-resolution specification.

- Keep **migration** (the initial guest-to-account transfer) distinct from **synchronization** (ongoing consistency across local and cloud workspaces).
- Turn on automatic background synchronization by default after successful migration. Users should not need to manage routine sync or manually retry after temporary connectivity loss.
- Synchronize changes as soon as practical when connectivity and user settings permit. A delay such as every two hours could make task completion appear unreliable across devices; scheduled intervals are deferred unless user research supports them.
- Separate the **sync trigger** (when Taskly attempts synchronization) from **sync conditions** (whether current connectivity/settings allow it).
- Keep Wi-Fi sync available. Let users control whether sync may use mobile data; the default for that preference remains to be decided.
- In Sync Settings, show last successful sync, pending changes when relevant, and clear sync errors. Retry automatically where possible and explain when action is needed.
- Offline edits remain available locally and sync when conditions permit.
- Do not copy one device’s OS notification schedule to every device. Sync reminder preferences; each device manages its own local notifications and permissions.

### New-device synchronization — approved direction

- When a signed-in user opens Taskly on a new device, authenticate and download their existing cloud workspace automatically.
- Include tasks, projects, project-task relationships, tags, task notes, due dates/schedules, completion states/timestamps, archived records, and reminder preferences.
- Make the app usable as soon as the initial workspace data is available locally; do not wait for all ongoing/background synchronization to finish.
- Continue syncing remaining changes in the background and show sync status only when useful (for example, pending changes or an error).
- Keep the downloaded workspace in the local database so the device can work offline after the initial download.
- A new device schedules its own local notifications from the synchronized reminder preferences, subject to that device’s notification permission. Do not copy another device’s OS notification schedule.
- If the new device already contains a guest workspace, follow the explicit guest-to-account merge journey in 1.2.7 rather than replacing either workspace.
- A new device needs connectivity to authenticate and obtain the initial cloud workspace. If that is unavailable, explain that sign-in/download is pending and preserve any local guest workspace.

### Local notifications across devices — proposed behavior

- Synchronize each task’s reminder preference and timing, but never synchronize the operating system’s notification schedule itself.
- Each device independently creates, updates, or cancels its local notification based on the synced task state and that device’s notification permission.
- If permission is denied on one device, reminders can still fire on another device where permission is granted.
- If reminders are enabled on multiple devices, each may notify the user. Provide a per-device **Reminders on this device** control so people can avoid duplicate alerts on a tablet or other secondary device.
- When a task is completed or deleted, synchronize that state and cancel its pending local notification on every device as each receives the change.
- When a task’s reminder or due date changes, update the local notification schedule on each device after synchronization.
- If a device is offline when a task is completed, deleted, or rescheduled elsewhere, it may still deliver the old local reminder before reconnecting. Apply the latest state and cancel/update the notification once synchronization resumes.

### Sync status and error visibility — proposed behavior

- **Normal sync:** synchronize quietly in the background. Do not show a constant spinner, banner, or success notification when everything is working.
- **Pending changes:** when changes are waiting because the device is offline or a sync condition is not met, show a subtle status indicator. The person can continue using Taskly normally.
- **Temporary failure:** show a clear but unobtrusive message when a sync failure affects confidence in the current state. Retry automatically when possible; do not ask users to troubleshoot ordinary network interruptions.
- **Action required:** if recovery needs a user decision or credentials, explain the specific action in plain language and provide a direct route to resolve it. Do not present a generic technical error.
- **Last successful sync:** make the time available in Settings, with pending/error status where relevant. Do not feature it prominently on Today.
- **Initial sync on a new device:** communicate that the workspace is being prepared. Provide access as soon as the initial data is available locally; continue remaining synchronization in the background.

Principle: synchronization stays invisible when it works and transparent when something needs attention.

### Expired authentication and reauthentication — proposed behavior

- An expired or invalid account session pauses cloud upload/download; it does not lock or sign the person out of the local workspace.
- Core task, project, and reminder-preference management remains available from local data. Local changes continue to save and queue for synchronization.
- Do not discard, replace, or overwrite local changes while authentication is unavailable.
- When connectivity returns or a sync attempt reveals that authentication is required, show a clear, dismissible message that sync is paused and sign-in is needed to resume it.
- Do not repeatedly interrupt the person. Keep the sync status visible in Settings and offer reauthentication when the person chooses to resume sync or use a cloud-dependent action.
- After successful reauthentication, resume synchronization automatically and retain the normal sync-status behavior.
- If reauthentication fails or the device remains offline, explain the state plainly and leave the local workspace usable.

Principle: an expired account session must never make locally stored tasks inaccessible.

### Interrupted synchronization and recovery — approved behavior

**Guiding principle:** The user should never have to worry whether an ordinary task edit was saved because the internet connection disappeared.

1. **Internet disconnects:** Taskly continues working normally from the local workspace.
2. **User makes changes offline:** Save each change locally first and queue it for synchronization. Show a subtle pending state when useful; do not block normal use.
3. **Internet returns:** Resume synchronization automatically when conditions permit.
4. **Synchronization fails repeatedly:** Retry in the background without interrupting ordinary task use or requiring manual retry for transient network failures.
5. **App closes during synchronization:** Keep pending changes durably stored locally. Resume synchronization when Taskly runs again.
6. **Partial synchronization:** Track operation progress and use stable record identifiers/idempotent operations so retrying does not create duplicate tasks, projects, tags, or relationships.
7. **Permanent or actionable failure:** Preserve local changes, do not claim sync completed, explain the problem in plain language, and provide an appropriate recovery action (for example, reauthenticate or retry after resolving a specific issue).

Ordinary network interruptions are handled automatically. Surface a prompt only when the person needs to take an action that the app cannot safely perform itself.

### Offline edit conflict handling — proposed default

- Use stable task, project, and tag identifiers so an offline edit updates the existing record rather than creating a duplicate.
- If devices change different fields of the same record, merge the changes field by field. For example, a title edit on one device and a due-date edit on another both survive.
- If devices change the same field while offline, resolve automatically using the latest valid field revision. The technical ordering must not rely on device wall-clock timestamps alone, since device clocks can differ.
- Keep the overwritten same-field value recoverable in conflict/history metadata where feasible. Do not show routine conflict dialogs; preserve unrelated edits without interrupting the person.
- Do not identify different records as duplicates based only on matching titles.
- Deletion synchronization is approved: deleting a task on one device deletes it across synchronized devices automatically. Offline devices receive the deletion when they reconnect. A stale offline edit must not resurrect a deleted task; deletion wins without a delete-versus-edit dialog.
- The immediate Undo action after task deletion remains part of the task-management journey and is separate from sync conflict resolution.
- Define explicit behavior for remaining status conflicts before finalizing this journey: complete versus reopen, project delete versus task edits, and concurrent edits to longer task notes. If a conflict cannot be resolved safely without losing work, preserve both versions and ask the user to choose.

This is the recommended product behavior; the revision/version mechanism and conflict record storage are technical design decisions.

## 1.3 Information architecture

### 1.3.1 Main navigation structure — proposal

Use a five-position bottom navigation inspired by the reference bar, with the central Add action visually distinct:

| Position | Destination | Purpose |
| --- | --- | --- |
| 1 | **Today** | Daily overview: Needs attention, due today, and a small upcoming/progress summary. Default landing destination. |
| 2 | **Tasks** | All Tasks, with Active and Completed views and groups for Overdue, Today, Upcoming, and Anytime. |
| Center | **Add** | Opens a labeled quick-action sheet. Primary action is New task; New project is also available. Standalone Note is omitted while deferred. Reminders are configured within a task, not as independent records. |
| 4 | **Projects** | Active and Archived personal projects, with project detail and derived task progress. |
| 5 | **Calendar** | Week/Month task schedule and agenda. The first version displays dated tasks; it is not a separate meeting or external-calendar system. |

### Navigation rules

- Keep Settings, profile/account, theme, notification preferences, and sync status in the profile/avatar menu from the app bar; these are lower-frequency destinations and do not need a primary tab.
- Keep **Completed** inside Tasks rather than allocating it a bottom-navigation slot.
- Do not add a Notes tab while standalone notes are deferred. Task-attached notes live in Task Details.
- Keep sign-in optional and separate from primary navigation.
- A task opened from Today, Tasks, a Project, or Calendar uses the same Task Details screen. Back returns to the originating context and preserves its navigation state.
- A project opened from Tasks or another entry point uses the same Project Details screen. Its tasks remain accessible through the general task views.
- The Add sheet should support quick task capture without forcing a project assignment. Project creation can also be initiated from Projects.

This is a proposal for review, not a locked navigation decision. The next IA work should map screen hierarchy and the relationships between Tasks, Projects, Calendar, Completed, and Settings.

