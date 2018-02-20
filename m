From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages update: asn1ate and asn2quickder
Date: Tue, 20 Feb 2018 11:18:31 +0000
Message-ID: <34161.c366946493@nixpkgs.nixlore.dev>
In-Reply-To: <34161@nixpkgs.nixlore.dev>
References: <34161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34161#issuecomment-366946493
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34161&attempt_id=58ae67f5-bd27-462a-baf1-a8f325bcb38f)

Partial log (click to expand)
```
Scanning dependencies of target asn1-spec-modules
[ 97%] Built target asn1-spec-modules
Scanning dependencies of target kxover_asn1_md
[ 98%] Build markdown text file kxover.md from ASN.1 spec
/nix/store/fcxliihmhm2ak9z4890gk0qw63zsbrcx-bash-4.4-p12/bin/bash: /tmp/nix-build-quickder-1.2-6.drv-0/source/python/scripts/asn1literate: /usr/bin/env: bad interpreter: No such file or directory
make[2]: *** [arpa2/CMakeFiles/kxover_asn1_md.dir/build.make:61: arpa2/doc/kxover.md] Error 126
make[1]: *** [CMakeFiles/Makefile2:1167: arpa2/CMakeFiles/kxover_asn1_md.dir/all] Error 2
make: *** [Makefile:152: all] Error 2
builder for ‘/nix/store/np8fkjzrp1lay1avgsw0a0yyclrzk61l-quickder-1.2-6.drv’ failed with exit code 2
error: build of ‘/nix/store/np8fkjzrp1lay1avgsw0a0yyclrzk61l-quickder-1.2-6.drv’ failed
```
