From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] light: 1.1.2 -> 1.2, use new udev support instead of setuid wrapper.
Date: Sun, 30 Sep 2018 12:26:15 +0000
Message-ID: <47554.c425717272@nixpkgs.nixlore.dev>
In-Reply-To: <47554@nixpkgs.nixlore.dev>
References: <47554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47554#issuecomment-425717272
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47554&attempt_id=87684c29-de36-4f3e-bea0-eec4ed119d4b)

Attempted: light

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4vkqhc211zy0bj4kmw2xl8r18qp4wnxz-light-1.2
shrinking /nix/store/4vkqhc211zy0bj4kmw2xl8r18qp4wnxz-light-1.2/bin/light
gzipping man pages under /nix/store/4vkqhc211zy0bj4kmw2xl8r18qp4wnxz-light-1.2/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4vkqhc211zy0bj4kmw2xl8r18qp4wnxz-light-1.2/lib  /nix/store/4vkqhc211zy0bj4kmw2xl8r18qp4wnxz-light-1.2/bin
patching script interpreter paths in /nix/store/4vkqhc211zy0bj4kmw2xl8r18qp4wnxz-light-1.2
checking for references to /build in /nix/store/4vkqhc211zy0bj4kmw2xl8r18qp4wnxz-light-1.2...
/nix/store/4vkqhc211zy0bj4kmw2xl8r18qp4wnxz-light-1.2
```
