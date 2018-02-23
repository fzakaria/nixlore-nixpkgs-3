From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arpoison: init at 0.7
Date: Fri, 23 Feb 2018 05:14:04 +0000
Message-ID: <35109.c367912052@nixpkgs.nixlore.dev>
In-Reply-To: <35109@nixpkgs.nixlore.dev>
References: <35109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35109#issuecomment-367912052
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35109&attempt_id=8dd37020-92a1-4ddb-8cb6-d8b0354df11a)

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/r591z6jxs4is5ah8aj3kyda4fjd4a9z0-arpoison-0.7
shrinking /nix/store/r591z6jxs4is5ah8aj3kyda4fjd4a9z0-arpoison-0.7/bin/arpoison
gzipping man pages under /nix/store/r591z6jxs4is5ah8aj3kyda4fjd4a9z0-arpoison-0.7/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/r591z6jxs4is5ah8aj3kyda4fjd4a9z0-arpoison-0.7/bin 
patching script interpreter paths in /nix/store/r591z6jxs4is5ah8aj3kyda4fjd4a9z0-arpoison-0.7
checking for references to /tmp/nix-build-arpoison-0.7.drv-0 in /nix/store/r591z6jxs4is5ah8aj3kyda4fjd4a9z0-arpoison-0.7...
/nix/store/r591z6jxs4is5ah8aj3kyda4fjd4a9z0-arpoison-0.7
```
