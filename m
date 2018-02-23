From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix CUPS socket path to be default /var/run/cups/cups.sock
Date: Fri, 23 Feb 2018 11:31:35 +0000
Message-ID: <35390.c367985136@nixpkgs.nixlore.dev>
In-Reply-To: <35390@nixpkgs.nixlore.dev>
References: <35390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35390#issuecomment-367985136
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35390&attempt_id=8ae22c0f-b66a-4577-8cef-6bc160612e4c)

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/v13hmywvrxhr49j6fmwly0ysfin5bmcy-cups-2.2.6-dev/bin 
patching script interpreter paths in /nix/store/v13hmywvrxhr49j6fmwly0ysfin5bmcy-cups-2.2.6-dev
/nix/store/v13hmywvrxhr49j6fmwly0ysfin5bmcy-cups-2.2.6-dev/bin/cups-config: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-cups-2.2.6.drv-0 in /nix/store/v13hmywvrxhr49j6fmwly0ysfin5bmcy-cups-2.2.6-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/200px9f17cmprc07qc1dc00y3w2w41di-cups-2.2.6-man
gzipping man pages under /nix/store/200px9f17cmprc07qc1dc00y3w2w41di-cups-2.2.6-man/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/200px9f17cmprc07qc1dc00y3w2w41di-cups-2.2.6-man
checking for references to /tmp/nix-build-cups-2.2.6.drv-0 in /nix/store/200px9f17cmprc07qc1dc00y3w2w41di-cups-2.2.6-man...
/nix/store/a1ym7n7gds6wx485byqrz8y330smv2y0-cups-2.2.6
```
