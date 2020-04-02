From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xonotic: split glx, sdl, dedicated, data
Date: Thu, 02 Apr 2020 19:33:31 +0000
Message-ID: <83461.c608061580@nixpkgs.nixlore.dev>
In-Reply-To: <83461@nixpkgs.nixlore.dev>
References: <83461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83461#issuecomment-608061580
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some more testing, Both the sdl version and the glx version are running under Wayland (sway). The glx version automaticly starts Xwayland to run in in Xorg.
Under Xorg(plasma5) also both versions are running fine and the desktop file shows a logo (wofi under sway doesn't show any logos).
The dedicated binary also works fine providing my own test server at the moment which is perfectly running
