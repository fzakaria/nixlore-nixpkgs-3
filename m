From: "exlevan" <exlevan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pasystray: new package
Date: Fri, 07 Nov 2014 14:29:15 +0000
Message-ID: <4871.c62151659@nixpkgs.nixlore.dev>
In-Reply-To: <4871@nixpkgs.nixlore.dev>
References: <4871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4871#issuecomment-62151659
X-GitHub-Login: exlevan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `linux ++ openbsd ++ freebsd ++ netbsd` would be better choice, since on all these platforms both pulseaudio and xorg are supported.
On unrelated note, in `lib/platforms.nix`, shouldn't `netbsd` be included in `unix` and `all`?
