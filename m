From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: Fix CVE-2018-17082 (release-18.09)
Date: Sun, 25 Nov 2018 14:24:16 +0000
Message-ID: <50505.c441444306@nixpkgs.nixlore.dev>
In-Reply-To: <50505@nixpkgs.nixlore.dev>
References: <50505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50505#issuecomment-441444306
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50505&attempt_id=8f7e99a6-0cd0-4263-8987-69160cd445d3)

Attempted: php

Partial log (click to expand)
```
/nix/store/hs180arilc9vccw8dc2qqwmvidsx2ild-php-7.2.12/lib/build/config.guess: interpreter directive changed from " /bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/hs180arilc9vccw8dc2qqwmvidsx2ild-php-7.2.12/lib/build/shtool: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/hs180arilc9vccw8dc2qqwmvidsx2ild-php-7.2.12/lib/build/config.sub: interpreter directive changed from " /bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/hs180arilc9vccw8dc2qqwmvidsx2ild-php-7.2.12...
moving /nix/store/hs180arilc9vccw8dc2qqwmvidsx2ild-php-7.2.12/sbin/* to /nix/store/hs180arilc9vccw8dc2qqwmvidsx2ild-php-7.2.12/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/p0mcmn0a7nnyhqa0sfazws8nb5xldicv-php-7.2.12-dev
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/p0mcmn0a7nnyhqa0sfazws8nb5xldicv-php-7.2.12-dev
checking for references to /build in /nix/store/p0mcmn0a7nnyhqa0sfazws8nb5xldicv-php-7.2.12-dev...
/nix/store/hs180arilc9vccw8dc2qqwmvidsx2ild-php-7.2.12
```
