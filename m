From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: starting software in nix-shell: icon in taskbar not shown
Date: Sat, 12 Dec 2015 12:57:24 +0000
Message-ID: <11641.c164147691@nixpkgs.nixlore.dev>
In-Reply-To: <11641@nixpkgs.nixlore.dev>
References: <11641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11641#issuecomment-164147691
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is expected behavior. The icon must be installed to `/run/current-system/sw/share/icons/hicolor` for the taskbar, window manager, etc. to find it.
