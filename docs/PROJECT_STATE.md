# PROJECT_STATE

Last updated: 2026-12-18

## Now
- **Phase:** shipping
<!-- Phase changed: 2026-09-22 -->
- **Focus:** 1.0 (1005) is published: notarized+stapled DMG and Sparkle appcast live on apps.lucesumbrarum.com, with the update channel confirmed inside the shipped bundle. Remaining: real old-to-new update check, old-key revocation, release commits and user acceptance.
- **Execution:** [Implementation plan](../IMPLEMENTATION_PLAN.md) S1–S6 verified and merged. Ship audit (`check ship`) run 2026-12-18: found the 1005 rebuild missing `SUFeedURL`/`SUPublicEDKey` (built without feed env); fixed by rebuilding with feed config, re-notarizing and redeploying — DMG hash verified live. Feedback roster entry for `count-clock-wise` verified live. Distribution switched from zip to DMG everywhere (user decision).
- **Next:** Verify a real older-to-newer Sparkle update against the published DMG, commit the release work in both repos when requested, revoke the old API key `6HTCUZ9L7L` after the other Mac re-stores its notary profiles, and complete release acceptance (clean macOS 14 install, Launch at Login, notification delivery, feature review).
- **Current handoff:** [2026-12-17 session log → Resume](sessions/2026-12-17.md#resume) (2026-12-18 work not yet logged)

## Readiness
| Area | Status |
|---|---|
| Features | Independent persistent windows, labels/day offsets, timer modes, integer/fractional/DF timecode, favourites and offline city search |
| UI | AppKit settings, stable standard/Controls menus, context menu, status item, global shortcut, borderless/opacity/Spaces controls |
| Testing | 27 automated tests pass, including diagnostics, shortcuts, help/support identity, updater configuration and appearance-following face colors; signed bundle verification |
| Distribution | Public source repository; 1.0 (1005) live as a Developer ID-signed, notarized+stapled DMG with Sparkle appcast on apps.lucesumbrarum.com; Apple silicon, macOS 14+ |

## Recent
- 2026-12-18 — Published 1.0 (1005): switched distribution to a notarized+stapled DMG, put the Sparkle appcast and DMG live on apps.lucesumbrarum.com (hash-verified), and finished the icon redesign as a full `12:34:43:21` timecode readout. The ship audit caught the 1005 rebuild shipping without the Sparkle feed config; rebuilt, re-notarized and redeployed. Also removed the stale pre-rename `Clock.app` that was hijacking the Dock icon via a duplicate bundle ID.
- 2026-12-17 — Redesigned the app icon from an analog clock to a timecode readout (00:00 + orange frames); 1.0 (1005) built and running for review. Rotated the notarization API key (all five profiles re-stored), notarized builds 1002–1004, generated the Sparkle key, and added the pin button, Command-P and appearance-following face colors; 27 tests pass.
- 2026-09-22 — Completed the public README gallery with the real app icon and four user-supplied captures covering the clock, countdown, city search and window shortcuts.
- 2026-09-22 — Published the tested source repository publicly; prepared and pushed an inactive App-Websites registration branch; confirmed notarization, Sparkle and external acceptance gates remain.
- 2026-09-22 — Renamed to Count Clock Wise with data identity preserved; added System/Light/Dark, shared Help/Feedback/tip integration, configurable shortcut, bounded logs and inactive-until-configured Sparkle updates.
- 2026-09-22 — User passed Tab resizing with Remember Window Frame enabled. Saved the working app and acceptance records in a local Git checkpoint; login and notification delivery remain unverified.
- 2026-09-22 — Refined Tab after user feedback: controls wrap around the current clock area. Fixed autosave restoring the stale full-window size on leaving compact mode; reproduced with Remember Window Frame enabled. All 13 tests pass, including repeated toggles and restoring the updated frame in a new controller.

## Notes
- Build: `scripts/build-app.sh`; test: `swift test`. Source remains a Swift package, without an Xcode project.
- Frame timecode is a local display, not LTC/MTC synchronization.
- Login launch is implemented through SMAppService; next-login behavior needs a real login check. Notification delivery depends on user permission.
- Public source: `https://github.com/Xpycode/CountClockWise`; `main` is the accepted working state.
