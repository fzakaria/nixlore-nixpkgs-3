From: "AlexSKaye" <AlexSKaye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xrandrHeads could use an option to designate primary monitor
Date: Sun, 19 Apr 2015 10:36:01 +0000
Message-ID: <7463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7463
X-GitHub-Login: AlexSKaye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my case I use xmobar, which appears on whichever monitor is designated as the primary. I'm sure there are other applications which make use of this option.

I can set it with e.g. `xrandr --output DVI-0 --primary`, however this change doesn't persist across boots, so since xrandrHeads generates xorg.conf monitor sections anyway, throwing in `"Option" "Primary" "true"` for a designated monitor would be a big help.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7463
