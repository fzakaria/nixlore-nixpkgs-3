From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GNOME Shell forgets about running Chromium (spawns new instances)
Date: Sat, 16 Jan 2016 23:24:25 +0000
Message-ID: <12433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12433
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somewhere between NixOS 15.09 and unstable, GNOME Shell became unaware whether or not it already has a running Chromium instance. This means it will spawn a _new_ Chromium instance each time I try to go jump back to my existing instance (with Super + "chro[...]").

Other programs are handled just fine (like "Terminal"), so I suspect this issue is due to a change in the chromium package and not gnome.

(Does anyone know how GNOME Shell finds out whether a program is currently running?)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12433
