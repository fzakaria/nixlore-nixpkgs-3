From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] retroarch: 1.6.0 -> 1.7.1
Date: Sat, 03 Mar 2018 23:37:03 +0000
Message-ID: <36237.c370188619@nixpkgs.nixlore.dev>
In-Reply-To: <36237@nixpkgs.nixlore.dev>
References: <36237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36237#issuecomment-370188619
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36237&attempt_id=cbbe1d77-347e-401d-8914-215f4651ca29)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8wvm6xpw4cqf23adkznq282qaj9cx7mr-retroarch-bare-1.7.1
shrinking /nix/store/8wvm6xpw4cqf23adkznq282qaj9cx7mr-retroarch-bare-1.7.1/bin/.retroarch-wrapped
gzipping man pages under /nix/store/8wvm6xpw4cqf23adkznq282qaj9cx7mr-retroarch-bare-1.7.1/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/8wvm6xpw4cqf23adkznq282qaj9cx7mr-retroarch-bare-1.7.1/bin 
patching script interpreter paths in /nix/store/8wvm6xpw4cqf23adkznq282qaj9cx7mr-retroarch-bare-1.7.1
checking for references to /tmp/nix-build-retroarch-bare-1.7.1.drv-0 in /nix/store/8wvm6xpw4cqf23adkznq282qaj9cx7mr-retroarch-bare-1.7.1...
building path(s) ‘/nix/store/4l9pamsgav1xwjmhdqygx89fh148sl1c-retroarch-1.7.1’
/nix/store/4l9pamsgav1xwjmhdqygx89fh148sl1c-retroarch-1.7.1
```
