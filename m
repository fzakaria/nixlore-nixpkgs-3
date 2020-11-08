From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS image generation tests
Date: Sun, 08 Nov 2020 09:31:01 +0000
Message-ID: <24973.c723551746@nixpkgs.nixlore.dev>
In-Reply-To: <24973@nixpkgs.nixlore.dev>
References: <24973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24973#issuecomment-723551746
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd say this is still important!

FWIW, in builds.sr.ht, we [do test](https://git.sr.ht/~sircmpwn/builds.sr.ht/tree/8d236e839b01a5356f8c8882c86591866f9aab94/images/nixos/functions#L31-49) the [NixOS images](https://git.sr.ht/~sircmpwn/builds.sr.ht/tree/8d236e839b01a5356f8c8882c86591866f9aab94/images/nixos) as part of the daily image refresh, so that's another way `make-disk-image.nix` gets indirectly tested
