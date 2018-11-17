From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: Fix CVE-2018-17082 (release-18.03)
Date: Sat, 17 Nov 2018 16:22:13 +0000
Message-ID: <50377.c439628942@nixpkgs.nixlore.dev>
In-Reply-To: <50377@nixpkgs.nixlore.dev>
References: <50377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50377#issuecomment-439628942
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50377&attempt_id=f6c4edb1-a823-4b74-95d2-f3f4cd7cb4cf)

Attempted: php

Partial log (click to expand)
```
/nix/store/n4znj3y9c08y0fhzpfj0vv84kp5c6wmm-php-7.2.12/bin/pear: interpreter directive changed from "/bin/sh" to "/nix/store/lw7xaqhakk0i1c631m3cvac3x4lc5gr5-bash-4.4-p12/bin/sh"
/nix/store/n4znj3y9c08y0fhzpfj0vv84kp5c6wmm-php-7.2.12/bin/phpize: interpreter directive changed from "/bin/sh" to "/nix/store/lw7xaqhakk0i1c631m3cvac3x4lc5gr5-bash-4.4-p12/bin/sh"
/nix/store/n4znj3y9c08y0fhzpfj0vv84kp5c6wmm-php-7.2.12/bin/php-config: interpreter directive changed from " /bin/sh" to "/nix/store/lw7xaqhakk0i1c631m3cvac3x4lc5gr5-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/n4znj3y9c08y0fhzpfj0vv84kp5c6wmm-php-7.2.12...
moving /nix/store/n4znj3y9c08y0fhzpfj0vv84kp5c6wmm-php-7.2.12/sbin/* to /nix/store/n4znj3y9c08y0fhzpfj0vv84kp5c6wmm-php-7.2.12/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/8nvvf5nr5q0zld075z6vmy96ryw0hww4-php-7.2.12-dev
strip is /nix/store/k8b9hqv58dd1z0j4ikak24ykndcm91s6-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/8nvvf5nr5q0zld075z6vmy96ryw0hww4-php-7.2.12-dev
checking for references to /build in /nix/store/8nvvf5nr5q0zld075z6vmy96ryw0hww4-php-7.2.12-dev...
/nix/store/n4znj3y9c08y0fhzpfj0vv84kp5c6wmm-php-7.2.12
```
