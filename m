From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: Fix CVE-2018-17082 (release-18.03)
Date: Thu, 15 Nov 2018 01:21:10 +0000
Message-ID: <50377.c438880455@nixpkgs.nixlore.dev>
In-Reply-To: <50377@nixpkgs.nixlore.dev>
References: <50377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50377#issuecomment-438880455
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50377&attempt_id=d194f811-43c3-4754-a9cf-97b20102b15c)

Attempted: php56, php70, php71, php72

Partial log (click to expand)
```
checking for references to /build in /nix/store/v8dwd1251arsdya12a9r5sx36vgrifhz-php-7.1.24...
moving /nix/store/v8dwd1251arsdya12a9r5sx36vgrifhz-php-7.1.24/sbin/* to /nix/store/v8dwd1251arsdya12a9r5sx36vgrifhz-php-7.1.24/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/9kbdgja0dv4r4p4cknylmcy08h8j9g3b-php-7.1.24-dev
strip is /nix/store/k8b9hqv58dd1z0j4ikak24ykndcm91s6-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/9kbdgja0dv4r4p4cknylmcy08h8j9g3b-php-7.1.24-dev
checking for references to /build in /nix/store/9kbdgja0dv4r4p4cknylmcy08h8j9g3b-php-7.1.24-dev...
/nix/store/g0dn6g2zjra5ahr6qczmvgh0dijki21m-php-5.6.38
/nix/store/lgqy241p4ga9zj719dfsiisgkfk9qrca-php-7.0.32
/nix/store/v8dwd1251arsdya12a9r5sx36vgrifhz-php-7.1.24
/nix/store/n4znj3y9c08y0fhzpfj0vv84kp5c6wmm-php-7.2.12
```
