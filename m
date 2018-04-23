From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cdparanoia: Fix private keyword in header
Date: Mon, 23 Apr 2018 16:41:52 +0000
Message-ID: <36979.c383642186@nixpkgs.nixlore.dev>
In-Reply-To: <36979@nixpkgs.nixlore.dev>
References: <36979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36979#issuecomment-383642186
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36979&attempt_id=4e4d0313-9bdc-41aa-98a4-f5b5c2e4b4f3)

Attempted: cdparanoia

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/svz6ymj04cf6m7spw18r7f1jm86xnxds-cdparanoia-III-10.2
shrinking /nix/store/svz6ymj04cf6m7spw18r7f1jm86xnxds-cdparanoia-III-10.2/lib/libcdda_interface.so.0.10.2
shrinking /nix/store/svz6ymj04cf6m7spw18r7f1jm86xnxds-cdparanoia-III-10.2/lib/libcdda_paranoia.so.0.10.2
shrinking /nix/store/svz6ymj04cf6m7spw18r7f1jm86xnxds-cdparanoia-III-10.2/bin/cdparanoia
gzipping man pages under /nix/store/svz6ymj04cf6m7spw18r7f1jm86xnxds-cdparanoia-III-10.2/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/svz6ymj04cf6m7spw18r7f1jm86xnxds-cdparanoia-III-10.2/lib  /nix/store/svz6ymj04cf6m7spw18r7f1jm86xnxds-cdparanoia-III-10.2/bin
patching script interpreter paths in /nix/store/svz6ymj04cf6m7spw18r7f1jm86xnxds-cdparanoia-III-10.2
checking for references to /build in /nix/store/svz6ymj04cf6m7spw18r7f1jm86xnxds-cdparanoia-III-10.2...
/nix/store/svz6ymj04cf6m7spw18r7f1jm86xnxds-cdparanoia-III-10.2
```
