From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] diff-pdf: init at 2017-12-30.
Date: Tue, 06 Feb 2018 18:08:51 +0000
Message-ID: <34674.c363512691@nixpkgs.nixlore.dev>
In-Reply-To: <34674@nixpkgs.nixlore.dev>
References: <34674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34674#issuecomment-363512691
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34674&attempt_id=22d60288-5282-41ab-a050-e64a89eca301)

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/38r9l9mgw5x42mj29sgpjii9qsrzpcc6-diff-pdf-2017-12-30
shrinking /nix/store/38r9l9mgw5x42mj29sgpjii9qsrzpcc6-diff-pdf-2017-12-30/bin/diff-pdf
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/38r9l9mgw5x42mj29sgpjii9qsrzpcc6-diff-pdf-2017-12-30/bin
patching script interpreter paths in /nix/store/38r9l9mgw5x42mj29sgpjii9qsrzpcc6-diff-pdf-2017-12-30
checking for references to /build in /nix/store/38r9l9mgw5x42mj29sgpjii9qsrzpcc6-diff-pdf-2017-12-30...
/nix/store/38r9l9mgw5x42mj29sgpjii9qsrzpcc6-diff-pdf-2017-12-30
```
