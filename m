From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] php: 7.2.11 -> 7.2.12, 7.1.23 -> 7.1.24 (CVE-2018-17082)
Date: Tue, 27 Nov 2018 16:20:32 +0000
Message-ID: <51091.c442120423@nixpkgs.nixlore.dev>
In-Reply-To: <51091@nixpkgs.nixlore.dev>
References: <51091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51091#issuecomment-442120423
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51091&attempt_id=84a1acf1-f27f-4110-9ee0-3a299e6def24)

Attempted: php71, php72

Partial log (click to expand)
```
/nix/store/48cl4x86sv8g11bv6l5hqgk29ay7c8zh-php-7.2.12/lib/build/shtool: interpreter directive changed from "/bin/sh" to "/nix/store/yal8k8rgbaj8p9vi08q1kh21ls0ndq95-bash-4.4-p23/bin/sh"
/nix/store/48cl4x86sv8g11bv6l5hqgk29ay7c8zh-php-7.2.12/lib/build/config.sub: interpreter directive changed from " /bin/sh" to "/nix/store/yal8k8rgbaj8p9vi08q1kh21ls0ndq95-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/48cl4x86sv8g11bv6l5hqgk29ay7c8zh-php-7.2.12...
moving /nix/store/48cl4x86sv8g11bv6l5hqgk29ay7c8zh-php-7.2.12/sbin/* to /nix/store/48cl4x86sv8g11bv6l5hqgk29ay7c8zh-php-7.2.12/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/cb4j9qnjcrx8h8b7n4gdckphbrq2h4nz-php-7.2.12-dev
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/cb4j9qnjcrx8h8b7n4gdckphbrq2h4nz-php-7.2.12-dev
checking for references to /build in /nix/store/cb4j9qnjcrx8h8b7n4gdckphbrq2h4nz-php-7.2.12-dev...
/nix/store/gliwgjkyg1qakghls3xx4fp9j2mz5d8v-php-7.1.24
/nix/store/48cl4x86sv8g11bv6l5hqgk29ay7c8zh-php-7.2.12
```
