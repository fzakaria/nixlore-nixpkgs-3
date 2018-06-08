From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddcutil: 0.9.0 -> 0.9.1
Date: Fri, 08 Jun 2018 18:11:28 +0000
Message-ID: <41719.c395843883@nixpkgs.nixlore.dev>
In-Reply-To: <41719@nixpkgs.nixlore.dev>
References: <41719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41719#issuecomment-395843883
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41719&attempt_id=01ddad12-971d-49ad-ba67-cc56967467f1)

Attempted: ddcutil

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/v365423rr6xqhq9h2aw9gjlpx42835jw-ddcutil-0.9.1
shrinking /nix/store/v365423rr6xqhq9h2aw9gjlpx42835jw-ddcutil-0.9.1/bin/ddcutil
shrinking /nix/store/v365423rr6xqhq9h2aw9gjlpx42835jw-ddcutil-0.9.1/lib/libddcutil.so.0.0.0
gzipping man pages under /nix/store/v365423rr6xqhq9h2aw9gjlpx42835jw-ddcutil-0.9.1/share/man/
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/v365423rr6xqhq9h2aw9gjlpx42835jw-ddcutil-0.9.1/lib  /nix/store/v365423rr6xqhq9h2aw9gjlpx42835jw-ddcutil-0.9.1/bin
patching script interpreter paths in /nix/store/v365423rr6xqhq9h2aw9gjlpx42835jw-ddcutil-0.9.1
checking for references to /build in /nix/store/v365423rr6xqhq9h2aw9gjlpx42835jw-ddcutil-0.9.1...
/nix/store/v365423rr6xqhq9h2aw9gjlpx42835jw-ddcutil-0.9.1
```
