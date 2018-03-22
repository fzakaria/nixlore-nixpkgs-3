From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetype: fix freetype-config
Date: Thu, 22 Mar 2018 23:11:39 +0000
Message-ID: <37669.c375487483@nixpkgs.nixlore.dev>
In-Reply-To: <37669@nixpkgs.nixlore.dev>
References: <37669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37669#issuecomment-375487483
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37669&attempt_id=23f4faee-1bba-4aaf-8fd5-cb5f5c100553)

Attempted: freetype

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/mhjsy1sqpagng5rmnyvyixnczascfakx-freetype-2.9/lib
patching script interpreter paths in /nix/store/mhjsy1sqpagng5rmnyvyixnczascfakx-freetype-2.9
checking for references to /build in /nix/store/mhjsy1sqpagng5rmnyvyixnczascfakx-freetype-2.9...
shrinking RPATHs of ELF executables and libraries in /nix/store/p1ydj6bpdrnsiskxwdijk55qi3mcqmph-freetype-2.9-dev
strip is /nix/store/fzawmqln44kzgaf4x36h1wycfsamgnnl-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/p1ydj6bpdrnsiskxwdijk55qi3mcqmph-freetype-2.9-dev/lib  /nix/store/p1ydj6bpdrnsiskxwdijk55qi3mcqmph-freetype-2.9-dev/bin
patching script interpreter paths in /nix/store/p1ydj6bpdrnsiskxwdijk55qi3mcqmph-freetype-2.9-dev
/nix/store/p1ydj6bpdrnsiskxwdijk55qi3mcqmph-freetype-2.9-dev/bin/.freetype-config-wrapped: interpreter directive changed from " /bin/sh" to "/nix/store/6gpx0pwc8hspgraxavc57rjryk3jqsnf-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/p1ydj6bpdrnsiskxwdijk55qi3mcqmph-freetype-2.9-dev...
/nix/store/mhjsy1sqpagng5rmnyvyixnczascfakx-freetype-2.9
```
