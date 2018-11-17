From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: Fix CVE-2018-17082 (release-18.09)
Date: Sat, 17 Nov 2018 16:22:32 +0000
Message-ID: <50505.c439628960@nixpkgs.nixlore.dev>
In-Reply-To: <50505@nixpkgs.nixlore.dev>
References: <50505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50505#issuecomment-439628960
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50505&attempt_id=4aba3021-4895-4133-9828-7b6f1a13afe9)

Attempted: php71, php72

Partial log (click to expand)
```
/nix/store/dw7qpindd3wg5ppysg3j1zf0pzmsy09p-php-7.1.24/lib/build/shtool: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/dw7qpindd3wg5ppysg3j1zf0pzmsy09p-php-7.1.24/lib/build/config.sub: interpreter directive changed from " /bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/dw7qpindd3wg5ppysg3j1zf0pzmsy09p-php-7.1.24...
moving /nix/store/dw7qpindd3wg5ppysg3j1zf0pzmsy09p-php-7.1.24/sbin/* to /nix/store/dw7qpindd3wg5ppysg3j1zf0pzmsy09p-php-7.1.24/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/1sgzp1h0asmbc6g9xqdh6s3n6nq104x3-php-7.1.24-dev
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/1sgzp1h0asmbc6g9xqdh6s3n6nq104x3-php-7.1.24-dev
checking for references to /build in /nix/store/1sgzp1h0asmbc6g9xqdh6s3n6nq104x3-php-7.1.24-dev...
/nix/store/dw7qpindd3wg5ppysg3j1zf0pzmsy09p-php-7.1.24
/nix/store/rmp83yhvlllmrqicsd6zhhvi2i9a110i-php-7.2.12
```
