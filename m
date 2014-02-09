From: "jameshfisher" <jameshfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing gnome-terminal fails; could not find gtk-builder-convert
Date: Sun, 09 Feb 2014 14:00:02 +0000
Message-ID: <1718.c34574492@nixpkgs.nixlore.dev>
In-Reply-To: <1718@nixpkgs.nixlore.dev>
References: <1718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1718#issuecomment-34574492
X-GitHub-Login: jameshfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I understand that all those `system-path` packages are basically versions of my PATH, e.g. my current one `/run/current-system/sw` which symlinks to one of those packages.
