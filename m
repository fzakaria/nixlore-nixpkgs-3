From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arcanist: 20170323 -> 20180916
Date: Mon, 17 Sep 2018 12:35:09 +0000
Message-ID: <46755.c421996925@nixpkgs.nixlore.dev>
In-Reply-To: <46755@nixpkgs.nixlore.dev>
References: <46755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46755#issuecomment-421996925
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46755&attempt_id=da93dc17-3ff6-4a88-9ec7-f92ea4d3ca61)

Attempted: arcanist

Partial log (click to expand)
```
/nix/store/sd2zvlsp8q2as92ykgsbain87g9r5kfb-arcanist-20180916/libexec/libphutil/scripts/sandpit/harden_directory.php: interpreter directive changed from "/usr/bin/env php" to "/nix/store/ax4ld5rmnagcff08srgxbjpsb75vsmf4-php-7.2.10/bin/php"
/nix/store/sd2zvlsp8q2as92ykgsbain87g9r5kfb-arcanist-20180916/libexec/arcanist/bin/arc: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/sd2zvlsp8q2as92ykgsbain87g9r5kfb-arcanist-20180916/libexec/arcanist/scripts/repository/binary_safe_diff.sh: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/sd2zvlsp8q2as92ykgsbain87g9r5kfb-arcanist-20180916/libexec/arcanist/scripts/arcanist.php: interpreter directive changed from "/usr/bin/env php" to "/nix/store/ax4ld5rmnagcff08srgxbjpsb75vsmf4-php-7.2.10/bin/php"
/nix/store/sd2zvlsp8q2as92ykgsbain87g9r5kfb-arcanist-20180916/libexec/arcanist/scripts/hgdaemon/hgdaemon_client.php: interpreter directive changed from "/usr/bin/env php" to "/nix/store/ax4ld5rmnagcff08srgxbjpsb75vsmf4-php-7.2.10/bin/php"
/nix/store/sd2zvlsp8q2as92ykgsbain87g9r5kfb-arcanist-20180916/libexec/arcanist/scripts/hgdaemon/hgdaemon_server.php: interpreter directive changed from "/usr/bin/env php" to "/nix/store/ax4ld5rmnagcff08srgxbjpsb75vsmf4-php-7.2.10/bin/php"
checking for references to /build in /nix/store/sd2zvlsp8q2as92ykgsbain87g9r5kfb-arcanist-20180916...
wrong ELF type
wrong ELF type
/nix/store/sd2zvlsp8q2as92ykgsbain87g9r5kfb-arcanist-20180916
```
