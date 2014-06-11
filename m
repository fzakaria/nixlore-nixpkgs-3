From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Adjusting screen brightness in GNOME 3.12 causes endless password prompt loop
Date: Wed, 11 Jun 2014 22:22:00 +0000
Message-ID: <2908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2908
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While testing gnome 3.12 I tried the screen brightness widget up in the upper right corner. Immediately after moving the slider I got prompted for password (pkexec popup or something). But it would not accept my password and just kept popping up. This popup actually "hogs the whole screen" (it grays out other elements and alt-tab stops working), so I ended up restarting my machine and went back to gnome 3.10. In gnome 3.10 there is no password prompt when changing screen brightness.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2908
