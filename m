From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] live555: 2018.02.28 -> 2018.10.17
Date: Tue, 23 Oct 2018 04:43:38 +0000
Message-ID: <48825.c432089826@nixpkgs.nixlore.dev>
In-Reply-To: <48825@nixpkgs.nixlore.dev>
References: <48825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48825#issuecomment-432089826
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48825&attempt_id=b1de32ba-985d-44bf-8f26-0f77f2496873)

The following builds were skipped because they don't evaluate on x86_64-linux: vlc

Partial log (click to expand)
```
Cannot nix-instantiate `vlc' because:
error: while evaluating the attribute 'LIVE555_PREFIX' of the derivation 'vlc-3.0.4' at /var/lib/gc-of-borg/nix-root/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/gleber-bastion/pkgs/stdenv/generic/make-derivation.nix:178:11:
undefined variable 'live555' at /var/lib/gc-of-borg/nix-root/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/gleber-bastion/pkgs/applications/video/vlc/default.nix:49:20

```
