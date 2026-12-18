# Release service activation — feed live, activation near complete

## Notarization

Verified end-to-end on 2026-12-17 with the rotated App Store Connect API key
(`CountClockWise` keychain profile): the Developer ID-signed 1.0 (1002) build was
submitted, **Accepted** by Apple's notary, stapled, and approved by Gatekeeper
(`source=Notarized Developer ID`). The final 1.0 (1005) release was notarized and
stapled twice on 2026-12-18 (app zip and DMG, both **Accepted**, stapled, validated);
the shipped DMG's app carries `SUFeedURL` + `SUPublicEDKey` — the first 1005 rebuild
had shipped without them because `scripts/build-app.sh` was run without the feed
environment variables (caught by the 2026-12-18 ship audit).

Build the release with:
`CLOCK_FEED_URL=https://apps.lucesumbrarum.com/count-clock-wise/appcast.xml CLOCK_UPDATE_PUBLIC_KEY=<Ed25519 public key> scripts/build-app.sh`

The old API key `6HTCUZ9L7L` is not revoked yet — do that only after the other
Mac has re-stored its notary profiles (`~/ProgrammingProjects/99-AUTH/rotate-notary-credentials.command`,
carried by Syncthing).

## Feedback and tip personalization

The shared public roster at `https://apps.lucesumbrarum.com/apps.json` **contains** the
`count-clock-wise` entry (verified live 2026-12-18), so `feedback-submit.php` accepts the
native form's `app=count-clock-wise` submissions. Do not send test submissions as part of
an automated build. Tip personalization uses the same slug via `donate.html`.

## Signed automatic updates — LIVE

Sparkle 2.10.0 is embedded, signed and configured in 1.0 (1005): the app carries
`SUFeedURL` = `https://apps.lucesumbrarum.com/count-clock-wise/appcast.xml` and the public
half of the app-specific Ed25519 key (private key: `99-AUTH/countclockwise-sparkle-private.key`,
owner-only). The appcast and the notarized+stapled DMG are **published and hash-verified**
(2026-12-18): `count-clock-wise/appcast.xml` and `count-clock-wise/downloads/Count-Clock-Wise-1.0-1005.dmg`.
Distribution is DMG-only (user decision 2026-12-18); no zip enclosure.

Still to do before activation is complete:

1. Verify a real older-to-newer update with the published artifact. Do not claim a fixture or
   missing-channel check proves delivery.

## Remaining acceptance

- macOS 14 / clean-user installation (the development Mac runs macOS 27.2).
- Actual Launch at Login with the installed app enabled.
- Notification permission, successful delivery and denied-permission feedback.
- User review of Appearance, Help, Feedback, tip handoff and custom shortcut use.
- Public-release Gatekeeper acceptance after notarization/stapling.
