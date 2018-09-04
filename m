From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghostscript: 9.22 -> 9.24 (security)
Date: Tue, 04 Sep 2018 17:13:27 +0000
Message-ID: <46047.c418447172@nixpkgs.nixlore.dev>
In-Reply-To: <46047@nixpkgs.nixlore.dev>
References: <46047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46047#issuecomment-418447172
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46047&attempt_id=afc36e62-f799-46ac-bc94-f0f6be3a0e1b)

Attempted: ghostscript

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/aq7d19pfm58j7hs9zaiz39lvbgr4vxw0-ghostscript-9.24-man
gzipping man pages under /nix/store/aq7d19pfm58j7hs9zaiz39lvbgr4vxw0-ghostscript-9.24-man/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/aq7d19pfm58j7hs9zaiz39lvbgr4vxw0-ghostscript-9.24-man
checking for references to /build in /nix/store/aq7d19pfm58j7hs9zaiz39lvbgr4vxw0-ghostscript-9.24-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/cg3kgck7q3lwx8ygwy9b16k98vmylqp3-ghostscript-9.24-doc
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/cg3kgck7q3lwx8ygwy9b16k98vmylqp3-ghostscript-9.24-doc
checking for references to /build in /nix/store/cg3kgck7q3lwx8ygwy9b16k98vmylqp3-ghostscript-9.24-doc...
/nix/store/7yyg03lp72jkf7b1zv4sfdz84aqahmiy-ghostscript-9.24
```
