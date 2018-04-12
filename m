From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purple-hangouts: 2017-10-08 -> 2018-03-28
Date: Thu, 12 Apr 2018 11:19:45 +0000
Message-ID: <38819.c380770601@nixpkgs.nixlore.dev>
In-Reply-To: <38819@nixpkgs.nixlore.dev>
References: <38819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38819#issuecomment-380770601
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38819&attempt_id=b8c621c1-48bb-44b4-96e3-84ab3682a732)

Attempted: purple-hangouts

Partial log (click to expand)
```
installing
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6mqg778pl46idjr67z1a42l5bvnksb19-purple-hangouts-hg-2018-03-28
shrinking /nix/store/6mqg778pl46idjr67z1a42l5bvnksb19-purple-hangouts-hg-2018-03-28/lib/pidgin/libhangouts.so
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6mqg778pl46idjr67z1a42l5bvnksb19-purple-hangouts-hg-2018-03-28/lib
patching script interpreter paths in /nix/store/6mqg778pl46idjr67z1a42l5bvnksb19-purple-hangouts-hg-2018-03-28
checking for references to /tmp/nix-build-purple-hangouts-hg-2018-03-28.drv-0 in /nix/store/6mqg778pl46idjr67z1a42l5bvnksb19-purple-hangouts-hg-2018-03-28...
/nix/store/6mqg778pl46idjr67z1a42l5bvnksb19-purple-hangouts-hg-2018-03-28
```
