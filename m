From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mako: init at 1.1
Date: Tue, 23 Oct 2018 19:04:33 +0000
Message-ID: <46606.c432378468@nixpkgs.nixlore.dev>
In-Reply-To: <46606@nixpkgs.nixlore.dev>
References: <46606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46606#issuecomment-432378468
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46606&attempt_id=72536175-f7ea-480c-bc7a-cc506faeb8f8)

Attempted: mako

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/p96gppkch1b5bb84s662mcdn3gdkax3y-mako-1.1
shrinking /nix/store/p96gppkch1b5bb84s662mcdn3gdkax3y-mako-1.1/bin/mako
gzipping man pages under /nix/store/p96gppkch1b5bb84s662mcdn3gdkax3y-mako-1.1/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/p96gppkch1b5bb84s662mcdn3gdkax3y-mako-1.1/bin
patching script interpreter paths in /nix/store/p96gppkch1b5bb84s662mcdn3gdkax3y-mako-1.1
/nix/store/p96gppkch1b5bb84s662mcdn3gdkax3y-mako-1.1/bin/makoctl: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/p96gppkch1b5bb84s662mcdn3gdkax3y-mako-1.1...
/nix/store/p96gppkch1b5bb84s662mcdn3gdkax3y-mako-1.1
```
