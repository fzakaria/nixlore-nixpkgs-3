From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emby: 3.3.0.0 -> 3.3.1.0
Date: Fri, 13 Apr 2018 12:56:12 +0000
Message-ID: <38900.c381126588@nixpkgs.nixlore.dev>
In-Reply-To: <38900@nixpkgs.nixlore.dev>
References: <38900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38900#issuecomment-381126588
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38900&attempt_id=dded347b-a423-4a19-91de-6b789e06782e)

Attempted: emby

Partial log (click to expand)
```
glibPreInstallPhase
installing
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/b5qx498y0lan20ran7ci7wdhlisvy1jd-emby-3.3.1.0
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/b5qx498y0lan20ran7ci7wdhlisvy1jd-emby-3.3.1.0/bin 
patching script interpreter paths in /nix/store/b5qx498y0lan20ran7ci7wdhlisvy1jd-emby-3.3.1.0
checking for references to /build in /nix/store/b5qx498y0lan20ran7ci7wdhlisvy1jd-emby-3.3.1.0...
/nix/store/b5qx498y0lan20ran7ci7wdhlisvy1jd-emby-3.3.1.0
```
