From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: Fix CVE-2018-17082 (release-18.09)
Date: Sat, 17 Nov 2018 15:51:30 +0000
Message-ID: <50505.c439626812@nixpkgs.nixlore.dev>
In-Reply-To: <50505@nixpkgs.nixlore.dev>
References: <50505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50505#issuecomment-439626812
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50505&attempt_id=aaeb6c2b-95d9-49df-a1af-b6be2c7e0431)

Attempted: php71, php72

Partial log (click to expand)
```
/nix/store/rmp83yhvlllmrqicsd6zhhvi2i9a110i-php-7.2.12/bin/peardev: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/rmp83yhvlllmrqicsd6zhhvi2i9a110i-php-7.2.12/bin/pecl: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/rmp83yhvlllmrqicsd6zhhvi2i9a110i-php-7.2.12...
moving /nix/store/rmp83yhvlllmrqicsd6zhhvi2i9a110i-php-7.2.12/sbin/* to /nix/store/rmp83yhvlllmrqicsd6zhhvi2i9a110i-php-7.2.12/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/89an60y5qc3pz02b5xk0z4jqspzgjz8k-php-7.2.12-dev
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/89an60y5qc3pz02b5xk0z4jqspzgjz8k-php-7.2.12-dev
checking for references to /build in /nix/store/89an60y5qc3pz02b5xk0z4jqspzgjz8k-php-7.2.12-dev...
/nix/store/dw7qpindd3wg5ppysg3j1zf0pzmsy09p-php-7.1.24
/nix/store/rmp83yhvlllmrqicsd6zhhvi2i9a110i-php-7.2.12
```
