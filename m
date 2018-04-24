From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfm-extra: 1.2.5 -> 1.3.0
Date: Tue, 24 Apr 2018 19:35:40 +0000
Message-ID: <39428.c384053609@nixpkgs.nixlore.dev>
In-Reply-To: <39428@nixpkgs.nixlore.dev>
References: <39428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39428#issuecomment-384053609
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39428&attempt_id=0882c118-c37b-46f1-aa32-86f80fccb29f)

Attempted: libfm-extra

Partial log (click to expand)
```
glibPreFixupPhase
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jfppsgl453gipb6vx66y4pcssxd7fq54-libfm-extra-1.3.0
shrinking /nix/store/jfppsgl453gipb6vx66y4pcssxd7fq54-libfm-extra-1.3.0/lib/libfm-extra.so.4.1.0
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jfppsgl453gipb6vx66y4pcssxd7fq54-libfm-extra-1.3.0/lib
patching script interpreter paths in /nix/store/jfppsgl453gipb6vx66y4pcssxd7fq54-libfm-extra-1.3.0
checking for references to /build in /nix/store/jfppsgl453gipb6vx66y4pcssxd7fq54-libfm-extra-1.3.0...
/nix/store/jfppsgl453gipb6vx66y4pcssxd7fq54-libfm-extra-1.3.0
```
