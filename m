From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma Wayland
Date: Sun, 29 Jul 2018 08:52:28 +0000
Message-ID: <43757.c408661959@nixpkgs.nixlore.dev>
In-Reply-To: <43757@nixpkgs.nixlore.dev>
References: <43757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43757#issuecomment-408661959
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suggest having a look at how the X11 session files are handled and then simply doing it the same way. Polluting ```/etc/wayland``` isn't really the way to go but I did that on my side because it was easy to fiddle with.
