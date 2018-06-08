From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] securefs: 0.8.1 -> 0.8.2
Date: Fri, 08 Jun 2018 06:23:54 +0000
Message-ID: <41658.c395660453@nixpkgs.nixlore.dev>
In-Reply-To: <41658@nixpkgs.nixlore.dev>
References: <41658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41658#issuecomment-395660453
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41658&attempt_id=bcf2aa07-85a1-49bd-8dee-a0f909980c12)

Attempted: securefs

Partial log (click to expand)
```
-- Install configuration: "Release"
-- Installing: /nix/store/lzk2yspjcrsyp18hanm8mmf9cy7lx1yk-securefs-0.8.2/bin/securefs
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lzk2yspjcrsyp18hanm8mmf9cy7lx1yk-securefs-0.8.2
shrinking /nix/store/lzk2yspjcrsyp18hanm8mmf9cy7lx1yk-securefs-0.8.2/bin/securefs
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lzk2yspjcrsyp18hanm8mmf9cy7lx1yk-securefs-0.8.2/bin
patching script interpreter paths in /nix/store/lzk2yspjcrsyp18hanm8mmf9cy7lx1yk-securefs-0.8.2
checking for references to /build in /nix/store/lzk2yspjcrsyp18hanm8mmf9cy7lx1yk-securefs-0.8.2...
/nix/store/lzk2yspjcrsyp18hanm8mmf9cy7lx1yk-securefs-0.8.2
```
