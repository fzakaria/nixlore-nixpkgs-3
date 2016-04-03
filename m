From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't install chicken scheme on darwin
Date: Sun, 03 Apr 2016 22:42:03 +0000
Message-ID: <12686.c205068899@nixpkgs.nixlore.dev>
In-Reply-To: <12686@nixpkgs.nixlore.dev>
References: <12686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12686#issuecomment-205068899
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can do one-off builds with broken packages by `NIXPKGS_ALLOW_BROKEN=1 nix-build`. For all I know, it could work fine on darwin now (it's been a while since it was disabled); it appears to be supported upstream, at any rate.
