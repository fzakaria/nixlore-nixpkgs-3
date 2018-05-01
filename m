From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] GNUs on Darwin
Date: Tue, 01 May 2018 05:07:49 +0000
Message-ID: <39790.c385600495@nixpkgs.nixlore.dev>
In-Reply-To: <39790@nixpkgs.nixlore.dev>
References: <39790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39790#issuecomment-385600495
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39790&attempt_id=798dabd5-210f-469a-96b5-270c86c40903)

Attempted: dejagnu, dirmngr, gcal, inetutils, jwhois, moe, ocrad, vcdimager

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/hnma00i8l99rylmq84wc7aj3cy4ab45s-inetutils-1.9.4/libexec  /nix/store/hnma00i8l99rylmq84wc7aj3cy4ab45s-inetutils-1.9.4/bin
patching script interpreter paths in /nix/store/hnma00i8l99rylmq84wc7aj3cy4ab45s-inetutils-1.9.4
/nix/store/s0r6azg9kg2pm9xhmnlhawlsvmy6lmwx-dejagnu-1.6
/nix/store/fv01cbqm79s1zwn3d3x9d57qm0nfvrz9-dirmngr-1.1.1
/nix/store/ka16vgxg450w98k2b46k86nsak3sjdr5-gcal-4.1
/nix/store/hnma00i8l99rylmq84wc7aj3cy4ab45s-inetutils-1.9.4
/nix/store/3nn62zg7xp6mwmya6zsm4cj5pnkfaps8-jwhois-4.0
/nix/store/pqla3gz8bq2rwaq7d27a3y8j2zxr9f1n-moe-1.9
/nix/store/f6dwjdkq3gzx8g7gfs7ya8kvsnwaxw3g-ocrad-0.26
/nix/store/bjjfpsp54ghjqdh4yyy1dd1j6v0yyc75-vcdimager-2.0.1
```
