From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Repology fixes
Date: Sat, 17 Nov 2018 23:11:30 +0000
Message-ID: <50528.c439654466@nixpkgs.nixlore.dev>
In-Reply-To: <50528@nixpkgs.nixlore.dev>
References: <50528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50528#issuecomment-439654466
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50528&attempt_id=ef85119b-6b61-4a47-b679-2a7f9c064b6e)

Attempted: feedreader, fwts, librepo, libskk, libsolv, ostree

Partial log (click to expand)
```
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8q7l3cq6n2vr5flxcnbrfal3wz1iwbqg-FeedReader-2.4.1/lib  /nix/store/8q7l3cq6n2vr5flxcnbrfal3wz1iwbqg-FeedReader-2.4.1/bin
patching script interpreter paths in /nix/store/8q7l3cq6n2vr5flxcnbrfal3wz1iwbqg-FeedReader-2.4.1
checking for references to /build in /nix/store/8q7l3cq6n2vr5flxcnbrfal3wz1iwbqg-FeedReader-2.4.1...
/nix/store/8q7l3cq6n2vr5flxcnbrfal3wz1iwbqg-FeedReader-2.4.1
/nix/store/0w645980h3w81gf2s8hgixqz12v7j97l-fwts-18.11.00
/nix/store/ylz71h4a4dc81n9k15n87lznzf50955k-librepo-1.9.2
/nix/store/bd3wrqpdckkr25ahfyiwklcrwa3aacfv-libskk-1.0.5
/nix/store/53gb2jm1jfnmm3kzg6zwn1131qfi3p1l-libsolv-0.7.1
/nix/store/prrcivbfr4p21n1z81kj9rchj5s4l449-ostree-2018.9
```
