From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] baekmuk-ttf: fix hash
Date: Wed, 31 Aug 2016 19:24:03 +0000
Message-ID: <18166.c243872640@nixpkgs.nixlore.dev>
In-Reply-To: <18166@nixpkgs.nixlore.dev>
References: <18166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18166#issuecomment-243872640
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that

> nix-hash --type sha256 --to-base32 08ab7dffb55d5887cc942ce370f5e33b756a55fbb4eaf0b90f244070e8d51882
> 10hqspl70h141ywz1smlzdanlx9vwgsp1qrcjk68fn2xnpzpvaq8

Looks like this PR only changes the base (which is okay, I suppose, base32 is more pleasing to the eye).
