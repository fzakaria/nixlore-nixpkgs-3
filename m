From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: 0.29.0 -> 0.29.1
Date: Tue, 02 Oct 2018 22:00:44 +0000
Message-ID: <47689.c426445269@nixpkgs.nixlore.dev>
In-Reply-To: <47689@nixpkgs.nixlore.dev>
References: <47689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47689#issuecomment-426445269
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47689&attempt_id=0c5cbebc-3f73-43d6-88ba-75c601fb365e)

Attempted: mpv

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dm0623q8ysfmgj60hq82azsxjbpl898a-mpv-0.29.1
shrinking /nix/store/dm0623q8ysfmgj60hq82azsxjbpl898a-mpv-0.29.1/lib/libmpv.so.1.101.0
shrinking /nix/store/dm0623q8ysfmgj60hq82azsxjbpl898a-mpv-0.29.1/bin/.mpv-wrapped
gzipping man pages under /nix/store/dm0623q8ysfmgj60hq82azsxjbpl898a-mpv-0.29.1/share/man/
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dm0623q8ysfmgj60hq82azsxjbpl898a-mpv-0.29.1/lib  /nix/store/dm0623q8ysfmgj60hq82azsxjbpl898a-mpv-0.29.1/bin
patching script interpreter paths in /nix/store/dm0623q8ysfmgj60hq82azsxjbpl898a-mpv-0.29.1
checking for references to /build in /nix/store/dm0623q8ysfmgj60hq82azsxjbpl898a-mpv-0.29.1...
/nix/store/dm0623q8ysfmgj60hq82azsxjbpl898a-mpv-0.29.1
```
