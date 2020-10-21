From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] qemu_test: disable features that are not needed for tests (closure 641 -> 335.3M)
Date: Wed, 21 Oct 2020 13:53:49 +0000
Message-ID: <49403.c713593202@nixpkgs.nixlore.dev>
In-Reply-To: <49403@nixpkgs.nixlore.dev>
References: <49403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49403#issuecomment-713593202
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 01:54 21.10.20, Michele Guerini Rocco wrote:
> It seems this change has been applied to `nixos-rebuild build-vm` too.
> I hope it's not intended because I found invaluable to simply start
> the SDL screen without using a remote viewer.

Oh that is by accident. I'll have a look on how that can be fixed.
