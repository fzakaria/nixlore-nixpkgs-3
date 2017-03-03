From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gVim does not recognise dead keys (for accents and diacritics)
Date: Fri, 03 Mar 2017 18:03:34 +0000
Message-ID: <23442.c284026122@nixpkgs.nixlore.dev>
In-Reply-To: <23442@nixpkgs.nixlore.dev>
References: <23442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23442#issuecomment-284026122
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hope that since you reproduced this, i do not need to describe my Xorg keyboard settings (i am not such a specialist).  Just in case, here is my output of `setxkbmap -query` in GNOME session:
```
rules:      evdev
model:      pc104
layout:     ca,us,ru,us
variant:    multix,,,
options:    grp:alt_shift_toggle,grp_led:scroll
```
