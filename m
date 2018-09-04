From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghostscript: 9.22 -> 9.24 (security)
Date: Tue, 04 Sep 2018 17:13:03 +0000
Message-ID: <46047.c418447059@nixpkgs.nixlore.dev>
In-Reply-To: <46047@nixpkgs.nixlore.dev>
References: <46047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46047#issuecomment-418447059
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46047&attempt_id=cca13cfd-0986-4b73-b06c-3c3f0f871b78)

Attempted: ghostscript

Partial log (click to expand)
```
/nix/store/s2yf2lcjp5pqgyvywifkq75b38b03znc-ghostscript-9.24/bin/ps2pdfwr: interpreter directive changed from "/bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
/nix/store/s2yf2lcjp5pqgyvywifkq75b38b03znc-ghostscript-9.24/bin/ps2ps: interpreter directive changed from "/bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
/nix/store/s2yf2lcjp5pqgyvywifkq75b38b03znc-ghostscript-9.24/bin/ps2ps2: interpreter directive changed from "/bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
/nix/store/s2yf2lcjp5pqgyvywifkq75b38b03znc-ghostscript-9.24/bin/unix-lpr.sh: interpreter directive changed from "/bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
gzipping man pages under /nix/store/r2b4239pv6rc6l3jah84isjycz4drshn-ghostscript-9.24-man/share/man/
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/r2b4239pv6rc6l3jah84isjycz4drshn-ghostscript-9.24-man
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/14ivks323aygpj76w78kn9l4p667svz5-ghostscript-9.24-doc
/nix/store/s2yf2lcjp5pqgyvywifkq75b38b03znc-ghostscript-9.24
```
