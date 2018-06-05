From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ponyc: 0.22.3 -> 0.22.5
Date: Tue, 05 Jun 2018 15:32:10 +0000
Message-ID: <41484.c394754869@nixpkgs.nixlore.dev>
In-Reply-To: <41484@nixpkgs.nixlore.dev>
References: <41484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41484#issuecomment-394754869
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41484&attempt_id=3d5bd912-c14d-4b04-888c-d59868b3b50a)

Attempted: ponyc

Partial log (click to expand)
```
Verifying
Writing ./examples.o
Linking ./examples1
All examples compile!
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fg222bh4nw2lw1ac12hwxzl116lkpia5-ponyc-0.22.5
shrinking /nix/store/fg222bh4nw2lw1ac12hwxzl116lkpia5-ponyc-0.22.5/lib/pony/0.22.5/bin/ponyc
patching script interpreter paths in /nix/store/fg222bh4nw2lw1ac12hwxzl116lkpia5-ponyc-0.22.5
checking for references to /build in /nix/store/fg222bh4nw2lw1ac12hwxzl116lkpia5-ponyc-0.22.5...
```
