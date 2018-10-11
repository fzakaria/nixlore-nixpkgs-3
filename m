From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libSM: 1.2.2 -> 1.2.3
Date: Thu, 11 Oct 2018 17:01:16 +0000
Message-ID: <48174.c429036302@nixpkgs.nixlore.dev>
In-Reply-To: <48174@nixpkgs.nixlore.dev>
References: <48174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48174#issuecomment-429036302
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48174&attempt_id=57439f77-ba0f-4d14-a309-946f7b9e63be)

The following builds were skipped because they don't evaluate on x86_64-darwin: xorg.libSM

Partial log (click to expand)
```
Cannot nix-instantiate `xorg.libSM' because:
error: access to path '/private/var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-ndndx-vm/default.nix' is forbidden in restricted mode

```
