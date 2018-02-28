From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gawk: 4.2.0 -> 4.2.1
Date: Wed, 28 Feb 2018 23:41:32 +0000
Message-ID: <36126.c369422711@nixpkgs.nixlore.dev>
In-Reply-To: <36126@nixpkgs.nixlore.dev>
References: <36126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36126#issuecomment-369422711
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36126&attempt_id=533c93fd-49b4-498a-af72-6dcae95122c1)

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/qlknfciwpkilcx4ipvcavpnlw6c8fwhz-gawk-4.2.1/lib  /nix/store/qlknfciwpkilcx4ipvcavpnlw6c8fwhz-gawk-4.2.1/libexec  /nix/store/qlknfciwpkilcx4ipvcavpnlw6c8fwhz-gawk-4.2.1/bin 
checking for references to /tmp/nix-build-gawk-4.2.1.drv-0 in /nix/store/qlknfciwpkilcx4ipvcavpnlw6c8fwhz-gawk-4.2.1...
shrinking RPATHs of ELF executables and libraries in /nix/store/y6347xvj6glvhfcqyrax8lgn0509bs8y-gawk-4.2.1-info
strip is /nix/store/d1prcspbh2qsviipvnaxizcj8l3g7fpw-bootstrap-tools/bin/strip
checking for references to /tmp/nix-build-gawk-4.2.1.drv-0 in /nix/store/y6347xvj6glvhfcqyrax8lgn0509bs8y-gawk-4.2.1-info...
shrinking RPATHs of ELF executables and libraries in /nix/store/6x3wlsnamr5w8kv7l2hjpk5azhxjw4f5-gawk-4.2.1-man
gzipping man pages under /nix/store/6x3wlsnamr5w8kv7l2hjpk5azhxjw4f5-gawk-4.2.1-man/share/man/
/nix/store/qlknfciwpkilcx4ipvcavpnlw6c8fwhz-gawk-4.2.1
strip is /nix/store/d1prcspbh2qsviipvnaxizcj8l3g7fpw-bootstrap-tools/bin/strip
checking for references to /tmp/nix-build-gawk-4.2.1.drv-0 in /nix/store/6x3wlsnamr5w8kv7l2hjpk5azhxjw4f5-gawk-4.2.1-man...
```
