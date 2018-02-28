From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdkafka: 0.9.5 -> 0.11.3
Date: Wed, 28 Feb 2018 03:52:24 +0000
Message-ID: <35991.c369113021@nixpkgs.nixlore.dev>
In-Reply-To: <35991@nixpkgs.nixlore.dev>
References: <35991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35991#issuecomment-369113021
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35991&attempt_id=c1f51867-03a7-4a39-9820-201ec07c1e1a)

Partial log (click to expand)
```
make[1]: Leaving directory '/tmp/nix-build-rdkafka-0.11.3.drv-0/source/src-cpp'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/z53qgvkdj04v2wspk7ril70qy1ckwh8k-rdkafka-0.11.3
shrinking /nix/store/z53qgvkdj04v2wspk7ril70qy1ckwh8k-rdkafka-0.11.3/lib/librdkafka++.so.1
shrinking /nix/store/z53qgvkdj04v2wspk7ril70qy1ckwh8k-rdkafka-0.11.3/lib/librdkafka.so.1
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/z53qgvkdj04v2wspk7ril70qy1ckwh8k-rdkafka-0.11.3/lib 
patching script interpreter paths in /nix/store/z53qgvkdj04v2wspk7ril70qy1ckwh8k-rdkafka-0.11.3
checking for references to /tmp/nix-build-rdkafka-0.11.3.drv-0 in /nix/store/z53qgvkdj04v2wspk7ril70qy1ckwh8k-rdkafka-0.11.3...
/nix/store/z53qgvkdj04v2wspk7ril70qy1ckwh8k-rdkafka-0.11.3
```
