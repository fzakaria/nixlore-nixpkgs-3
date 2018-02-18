From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages update: asn1ate and asn2quickder
Date: Sun, 18 Feb 2018 16:08:12 +0000
Message-ID: <34161.c366526508@nixpkgs.nixlore.dev>
In-Reply-To: <34161@nixpkgs.nixlore.dev>
References: <34161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34161#issuecomment-366526508
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34161&attempt_id=b79788b1-139b-4c84-bdde-7001a50331d2)

Partial log (click to expand)
```
[100%] Built target rfc5805_asn1_h
[100%] Built target rfc4120_asn1_h
[100%] Built target rfc4373_asn1_h
[100%] Built target rfc2315_asn1_h
[100%] Built target rfc7292_asn1_h
[100%] Built target kxover_asn1_h
[100%] Built target RemotePKCS11_asn1_h
make: *** [Makefile:152: all] Error 2
builder for '/nix/store/gwnyic3yjxqpz85bm572vcajgri02jzz-quickder-1.2-6.drv' failed with exit code 2
error: build of '/nix/store/gwnyic3yjxqpz85bm572vcajgri02jzz-quickder-1.2-6.drv' failed
```
