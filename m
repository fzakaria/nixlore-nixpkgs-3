From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] httperf: init at 0.9.1
Date: Fri, 27 Jul 2018 00:59:10 +0000
Message-ID: <44095.c408279377@nixpkgs.nixlore.dev>
In-Reply-To: <44095@nixpkgs.nixlore.dev>
References: <44095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44095#issuecomment-408279377
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44095&attempt_id=2053ca96-c922-49b7-ba5f-ceec72c5d865)

Attempted: httperf

Partial log (click to expand)
```
copied 'src/httperf' -> '/nix/store/yipcp0v7g123mp2xpf3l7d0cx3635zkg-httperf-0.9.1/bin/httperf'
removed 'src/httperf'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/yipcp0v7g123mp2xpf3l7d0cx3635zkg-httperf-0.9.1
shrinking /nix/store/yipcp0v7g123mp2xpf3l7d0cx3635zkg-httperf-0.9.1/bin/httperf
strip is /nix/store/a3nk8z2i7m7wa3jdckgv710n7j3yx4b5-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yipcp0v7g123mp2xpf3l7d0cx3635zkg-httperf-0.9.1/bin
patching script interpreter paths in /nix/store/yipcp0v7g123mp2xpf3l7d0cx3635zkg-httperf-0.9.1
checking for references to /build in /nix/store/yipcp0v7g123mp2xpf3l7d0cx3635zkg-httperf-0.9.1...
/nix/store/yipcp0v7g123mp2xpf3l7d0cx3635zkg-httperf-0.9.1
```
