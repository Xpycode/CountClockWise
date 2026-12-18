# Tasks

## Current Sprint
- [ ] Merge/deploy the validated App-Websites registration branch after deployment approval, then verify feedback and tip personalization without sending an automated submission. (Roster entry `count-clock-wise` is live and verified 2026-12-18; branch merge state still open.)
- [x] Rotate the flagged App Store Connect API key, store a fresh `CountClockWise` notarization profile, notarize/staple the release artifact and pass Gatekeeper. (Done 2026-12-17; 1005 re-verified 2026-12-18.)
- [ ] Verify a real older-to-newer Sparkle update against the published 1005 DMG (key generated, appcast + DMG live 2026-12-18; update check remains).
- [ ] Commit the 2026-12-17/18 release work in CountClockWise and the deployed appcast + DMG in App-Websites when requested.
- [ ] Revoke the old App Store Connect API key `6HTCUZ9L7L` once the other Mac re-stores its notary profiles.

## Backlog
- [ ] Finish broader user acceptance of the expanded Clock app, including duration validation. Tab compact/full resizing passed user acceptance on 2026-09-22.
- [ ] Verify installation and first launch on macOS 14 using a clean user or clean Mac.
- [ ] Verify Launch at Login through an actual login with the option enabled.
- [ ] Verify countdown notification delivery after notification permission is granted.

- [ ] **Align shortcut recording (2026-12-12).** Combine the monospaced value and Record Shortcut button into one editable field. Check Clear and Restore Default still work. See the [LLM-UsageStatus recorder standard](</Users/sim/ProgrammingProjects/0-DIRECTIONS/__DIRECTIONS/33_app-minimums.md#macos-shortcut-recorder>).
- [ ] **v1.1 — Icon Composer icon.** Migrate the app icon from the PNG-generated `.icns` (works, verified in Finder/Dock) to an Icon Composer `.icon` for correct macOS 26+ tile behavior.
- [ ] **v1.1 — build/ cleanup.** Remove the superseded `Count-Clock-Wise-1.0-1004.zip` once the 1005 release is accepted.

## Inbox
