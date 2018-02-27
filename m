From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lynis: 2.5.7 -> 2.6.2
Date: Tue, 27 Feb 2018 06:34:11 +0000
Message-ID: <35832.c368762772@nixpkgs.nixlore.dev>
In-Reply-To: <35832@nixpkgs.nixlore.dev>
References: <35832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35832#issuecomment-368762772
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35832&attempt_id=0fa4c6cc-0cbd-4384-9273-df7ab5b2a646)

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3p7sgkdkgh481fsd6k9qm8ms4gb0r70b-lynis-2.6.2
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/3p7sgkdkgh481fsd6k9qm8ms4gb0r70b-lynis-2.6.2/bin
patching script interpreter paths in /nix/store/3p7sgkdkgh481fsd6k9qm8ms4gb0r70b-lynis-2.6.2
/nix/store/3p7sgkdkgh481fsd6k9qm8ms4gb0r70b-lynis-2.6.2/bin/.lynis-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/3p7sgkdkgh481fsd6k9qm8ms4gb0r70b-lynis-2.6.2...
/nix/store/3p7sgkdkgh481fsd6k9qm8ms4gb0r70b-lynis-2.6.2
```
