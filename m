From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emby: 3.4.0.0 -> 3.4.1.0
Date: Fri, 11 May 2018 18:10:26 +0000
Message-ID: <40339.c388442599@nixpkgs.nixlore.dev>
In-Reply-To: <40339@nixpkgs.nixlore.dev>
References: <40339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40339#issuecomment-388442599
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40339&attempt_id=79289a42-9315-42ae-b35d-891659ee46ce)

Attempted: emby

Partial log (click to expand)
```
glibPreInstallPhase
installing
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7mry9qfd54sdmrwsz4xx570rw0scr9yi-emby-3.4.1.0
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7mry9qfd54sdmrwsz4xx570rw0scr9yi-emby-3.4.1.0/bin
patching script interpreter paths in /nix/store/7mry9qfd54sdmrwsz4xx570rw0scr9yi-emby-3.4.1.0
checking for references to /build in /nix/store/7mry9qfd54sdmrwsz4xx570rw0scr9yi-emby-3.4.1.0...
/nix/store/7mry9qfd54sdmrwsz4xx570rw0scr9yi-emby-3.4.1.0
```
