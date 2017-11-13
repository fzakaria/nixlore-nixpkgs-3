From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chromium: fix .desktop file name
Date: Mon, 13 Nov 2017 01:34:57 +0000
Message-ID: <23518.c343787210@nixpkgs.nixlore.dev>
In-Reply-To: <23518@nixpkgs.nixlore.dev>
References: <23518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23518#issuecomment-343787210
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just updated from `nixos-unstable` @ cfafd6f5a81 to `nixos-unstable` @ 7ebacd1a43d, which includes commits c7f00e361e48c0a25a9fc3903ead94901c3f418d and 84fb41dd2698321b3ab3b04b5620cad2796f7eef from this issue.  The Chromium menu item in the KDE application launcher (and in a quicklauch area I have on the desktop) now don't work, they still seem to expect a file `/run/current-system/sw/share/applications/chromium.desktop` (even after recreating the quicklaunch on the desktop).  Maybe the old path is cached somewhere, but I don't know where that might be ... ?
