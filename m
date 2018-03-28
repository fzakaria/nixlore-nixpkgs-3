From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: 7.2.3 -> 7.2.4
Date: Wed, 28 Mar 2018 08:22:56 +0000
Message-ID: <37972.c376803106@nixpkgs.nixlore.dev>
In-Reply-To: <37972@nixpkgs.nixlore.dev>
References: <37972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37972#issuecomment-376803106
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37972&attempt_id=8a1f7c3d-d5ba-446a-af74-90c1c47514a2)

Attempted: php

Partial log (click to expand)
```
/nix/store/6mmfpbqrdc9k7ryil0g03c9f3pmhpjd3-php-7.2.4/bin/peardev: interpreter directive changed from "/bin/sh" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/sh"
/nix/store/6mmfpbqrdc9k7ryil0g03c9f3pmhpjd3-php-7.2.4/bin/pecl: interpreter directive changed from "/bin/sh" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/sh"
/nix/store/6mmfpbqrdc9k7ryil0g03c9f3pmhpjd3-php-7.2.4/bin/php-config: interpreter directive changed from " /bin/sh" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/sh"
/nix/store/6mmfpbqrdc9k7ryil0g03c9f3pmhpjd3-php-7.2.4/lib/build/shtool: interpreter directive changed from "/bin/sh" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/sh"
/nix/store/6mmfpbqrdc9k7ryil0g03c9f3pmhpjd3-php-7.2.4/lib/build/config.guess: interpreter directive changed from " /bin/sh" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/sh"
/nix/store/6mmfpbqrdc9k7ryil0g03c9f3pmhpjd3-php-7.2.4/lib/build/config.sub: interpreter directive changed from " /bin/sh" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/sh"
moving /nix/store/6mmfpbqrdc9k7ryil0g03c9f3pmhpjd3-php-7.2.4/sbin/* to /nix/store/6mmfpbqrdc9k7ryil0g03c9f3pmhpjd3-php-7.2.4/bin
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/k2pm67lpm3i2dzqpy6ylymibaiwrqig1-php-7.2.4-dev
/nix/store/6mmfpbqrdc9k7ryil0g03c9f3pmhpjd3-php-7.2.4
```
