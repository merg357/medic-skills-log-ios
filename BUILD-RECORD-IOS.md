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
