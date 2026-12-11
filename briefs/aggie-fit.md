# Brief: Aggie Fit (NCAT Campus Recreation, demo build)

Read AGENT_BRIEF.md first: its tools, rules and final report all apply.
This build runs in **demo mode**: sample students only, no account, no sign-up,
no e-mail and no network backend. Ignore the account part of your persona's goal.

## What the app is
Aggie Fit is the gym app of N.C. A&T's Campus Recreation Center. Students check in
by showing a rotating QR code on their phone or tapping their Aggie OneCard at a
front-desk kiosk, see how busy the gym is, and book fitness classes.

## Facts you need (all expected, not bugs)
- Demo students on the first screen: **Jordan Smith** (active), **Taylor Brooks**
  (active), **Morgan Lee** (expired membership).
- The kiosk staff PIN is **2468**. The kiosk shows it on screen in demo mode on purpose.
- The gym follows the real NCAT hours in US Eastern time, whatever the phone's time zone.
  This week: Finals Week, Mon–Fri 8 am – 9 pm. From Sat Dec 12: Winter Break,
  weekdays 8 am – 5 pm, closed weekends. **"Closed" is correct outside those hours**,
  and a check-in refused because the gym is closed is expected. Report it only if the
  screen contradicts the hours it shows, or if the message is unclear.
- The check-in QR code changes every 30 seconds by design.
- Morgan being refused at the kiosk (expired membership) is expected. "Unknown card"
  being refused is expected. Judge whether the message is clear, not whether it is refused.
- The kiosk asks for the camera. On a simulator or emulator there is no real camera:
  allow or deny, either is fine. The "Demo · simulate a scan" buttons work without it.

## Your path (as your persona, about 30 actions in all)
1. **Sign in:** on the first screen, pick a demo student (Jordan unless your goal says
   otherwise). Look at the **Today** screen: gym open or closed, the crowd meter, the
   **busy times** chart, your next class.
2. **Check-in code:** tap **Show Check-In Code** (or the Check-In tab). Check the QR is fully visible and the
   text around it readable. Find **Reset check-in code** and use it once: does the app
   explain what it does, and does it confirm?
3. **Classes:** open the Classes tab. Switch days. **Book** a class, then **Cancel** it.
   Find a full class (one offering **Waitlist**) and join the waitlist: is your waitlist
   position clear? Leave it again. Check Today shows your booking while you hold one.
4. **Sign out** and go back to the first screen. Find the way yourself, as a new student
   would, and say how easy it was to find.
5. **Kiosk:** tap **Open Kiosk Scanner** under "Front desk".
   - Use the demo scan buttons: "Jordan's phone", "Taylor's card", "Morgan (expired)",
     "Unknown card". Read each result: who it is, checked in or out, or why refused.
   - Tap **Staff: Enter Banner ID**, enter PIN **2468**, unlock, then type a 9-digit Banner
     ID (try a wrong one such as 123456789, too) and **Check In**. Also try a wrong PIN once.
   - Leave with **Exit** (top of the kiosk). Make sure you can get back to the first screen.

## What to look for
- Anything broken: crashes, buttons that do nothing, a booking that does not show up,
  a state that does not update until you leave the screen.
- Layout on THIS device: cut or overlapping text, the QR code clipped, the keyboard
  hiding the PIN or Banner ID field or the button under it, content under the notch,
  home bar or tab bar, at your text size and in your theme (dark mode contrast).
- Text size and accessibility: controls with no name, touch targets that are too small,
  text that does not grow with the system size or grows until it breaks the layout.
- Confusing wording: anything a first-week student would not understand.

Do not report: demo data being fake, the visible demo PIN, "closed" during closed hours,
or the absence of real sign-in. Those are part of this demo build.
