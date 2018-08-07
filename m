From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qstopmotion: 2.3.2 -> 2.4.0
Date: Tue, 07 Aug 2018 22:59:35 +0000
Message-ID: <44642.c411229414@nixpkgs.nixlore.dev>
In-Reply-To: <44642@nixpkgs.nixlore.dev>
References: <44642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44642#issuecomment-411229414
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44642&attempt_id=2d18f0fc-62c0-49c7-8f06-055a281f0d77)

Attempted: qstopmotion

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pzwi0s5jpzpw0rbwy9n9r65h8jrczc6x-qstopmotion-2.4.0
/nix/store/pzwi0s5jpzpw0rbwy9n9r65h8jrczc6x-qstopmotion-2.4.0
shrinking /nix/store/pzwi0s5jpzpw0rbwy9n9r65h8jrczc6x-qstopmotion-2.4.0/bin/qstopmotion
gzipping man pages under /nix/store/pzwi0s5jpzpw0rbwy9n9r65h8jrczc6x-qstopmotion-2.4.0/share/man/
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pzwi0s5jpzpw0rbwy9n9r65h8jrczc6x-qstopmotion-2.4.0/bin
patching script interpreter paths in /nix/store/pzwi0s5jpzpw0rbwy9n9r65h8jrczc6x-qstopmotion-2.4.0
checking for references to /build in /nix/store/pzwi0s5jpzpw0rbwy9n9r65h8jrczc6x-qstopmotion-2.4.0...
postPatchMkspecs
```
