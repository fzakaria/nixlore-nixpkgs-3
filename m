From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] httplab: 0.1.0 -> 0.3.0
Date: Tue, 27 Feb 2018 03:38:27 +0000
Message-ID: <35730.c368736874@nixpkgs.nixlore.dev>
In-Reply-To: <35730@nixpkgs.nixlore.dev>
References: <35730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35730#issuecomment-368736874
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35730&attempt_id=1bf61c0b-2f64-4989-a103-37c2f3846714)

Partial log (click to expand)
```
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/2z9hyfpa7sa2rz4diy0vc91g2jvfcsgh-httplab-0.3.0-bin/bin
patching script interpreter paths in /nix/store/2z9hyfpa7sa2rz4diy0vc91g2jvfcsgh-httplab-0.3.0-bin
checking for references to /build in /nix/store/2z9hyfpa7sa2rz4diy0vc91g2jvfcsgh-httplab-0.3.0-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/f1ibkw2bgqmj0h2bihp49b0knq64sjh8-httplab-0.3.0
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/f1ibkw2bgqmj0h2bihp49b0knq64sjh8-httplab-0.3.0
/nix/store/f1ibkw2bgqmj0h2bihp49b0knq64sjh8-httplab-0.3.0/share/go/src/github.com/gchaincl/httplab/contrib/stunnel/makecert.sh: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/f1ibkw2bgqmj0h2bihp49b0knq64sjh8-httplab-0.3.0...
/nix/store/2z9hyfpa7sa2rz4diy0vc91g2jvfcsgh-httplab-0.3.0-bin
```
