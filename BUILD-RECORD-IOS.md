# medic-skills-log-ios — iOS Build Record

Stage: BUILDING (advanced from NOT STARTED on 2026-12-07, ios-port-push-daily).

## 2026-12-07
- Capacitor 7 + SPM project scaffolded — www/ = the shipped Android v1.1.0 flip core (app-src-v2; FREE + $0.99 pro_unlock per the Dec-4 flip ledger, all 9 flips executed in Play Console 2026-12-04). iOS cuts: promo-code entry REMOVED (blocks + promoGuard→wiring span; this generation's wiring is unguarded $p() calls, so the whole span went), store wording → App Store. JS syntax-verified.
- Native bridge: MedicBridgePlugin.swift + StoreKitManager.swift — fleet contract (BillingBridge via StoreKit `pro_unlock`; AndroidBridge shareText/saveTextFile/printDoc/printReport/setSubScreen/getFirstInstallTime-first-launch).
- Deployment target iOS 15.0, version 1.1 (2). Real icon + 2 alternates + splash.
- Bundle ID registered via ASC API: com.mergifystudios.medicskillslog (YD9X3S35FV). Profile "Medic Skills Log App Store" 11d894da-4226-4807-8572-82aa692ca38a (ACTIVE).
- GitHub repo merg357/medic-skills-log-ios created + pushed; 7 CI secrets set; compile-proof SUCCESS (47834778582, flipped-core rebuild 47835917454).
- Pricing: FREE + $0.99 pro_unlock IAP. Next: ASC app record → IAP product → signed build → TestFlight → listing pack → submit.

- ASC app record CREATED 2026-12-09: **6845264687** (Medic Skills Log, bundle com.mergifystudios.medicskillslog) — via scripted ASC web session (tunnel route, asc_create_app_tun2.py); verified by ASC API GET /v1/apps.

- 2026-12-10 (ios-port-push-daily): BUILDING → TESTFLIGHT — signed build Medic Skills Log (2) run 48556751752 VALID in ASC (API read-back) after the fleet P12-secret fix (secrets reset from the verified dist.p12/p12-password pair). pro_unlock IAP created + localized + $0.99 price schedule via ASC API (per-app unique product ID; see the queue run log for the ID table). Next: metadata/screenshots/privacy → submit (rebuild from patched main first where the product-ID patch postdates this build).

- 2026-12-12 (ios-port-push-daily): Listing pack created at appstore/listing.md; ASC metadata pushed via API (asc_meta_push_20261212.py + asc_price_avail_fix_20261211.py) and VERIFIED by ASC API read-back: description + keywords + promotional text + support URL set, build attached, versionString aligned to the VALID build marketing version, copyright set, subtitle + privacy URL set, categories set, age-rating declaration all-clean, App Review detail created, FREE price schedule + all-territory availability created. Remaining: screenshots, App Privacy (web UI), IAP-with-version submission, submit for review.

- 2026-12-16 (promo-fix lane): Fixed the fleet-template init crash — renderProState() dereferenced the iOS-cut #promo-more-wrap / #promo-pro-card elements unguarded (www/index.html:1170–1171), throwing at init and (for this app) blocking the first screen. Both lines guarded in the surrounding style (var mw/pc + if), promo UI stays cut on iOS. Verified: node --check OK; headless-Chromium render of the fixed www = zero page errors, active first view, full first screen (negative control: the pre-fix file throws "Uncaught TypeError" at the first promo line and activates no view). Build number 2 → 3. Compile-proof run 49812848261 SUCCESS; signed run 49813714672 SUCCESS; ASC build 3 (d13d5d63-d1f5-4b0e-82ae-8c5f4b0d05a7) VALID on API read-back — supersedes the defective build 2. Full record: apple goal hidden_files/ios-promofix-20261216.md.
