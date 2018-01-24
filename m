From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] busybox: bump copybuf, disable utmp/wtmp when not supported (musl)
Date: Wed, 24 Jan 2018 18:32:58 +0000
Message-ID: <34207.r91282298@nixpkgs.nixlore.dev>
In-Reply-To: <34207@nixpkgs.nixlore.dev>
References: <34207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34207#pullrequestreview-91282298
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success for system: x86_64-linux

```

post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wjb94grmm51f4yz697bjg6xm2nlr50fg-busybox-1.28.0
shrinking /nix/store/wjb94grmm51f4yz697bjg6xm2nlr50fg-busybox-1.28.0/bin/busybox
strip is /nix/store/vi79f177brsaqgiarjldil74cbryy3hn-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/wjb94grmm51f4yz697bjg6xm2nlr50fg-busybox-1.28.0/bin  /nix/store/wjb94grmm51f4yz697bjg6xm2nlr50fg-busybox-1.28.0/sbin 
patching script interpreter paths in /nix/store/wjb94grmm51f4yz697bjg6xm2nlr50fg-busybox-1.28.0
checking for references to /tmp/nix-build-busybox-1.28.0.drv-0 in /nix/store/wjb94grmm51f4yz697bjg6xm2nlr50fg-busybox-1.28.0...
moving /nix/store/wjb94grmm51f4yz697bjg6xm2nlr50fg-busybox-1.28.0/sbin/* to /nix/store/wjb94grmm51f4yz697bjg6xm2nlr50fg-busybox-1.28.0/bin
/nix/store/wjb94grmm51f4yz697bjg6xm2nlr50fg-busybox-1.28.0
```
