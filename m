From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arcanist: 20170323 -> 20180916
Date: Mon, 17 Sep 2018 12:35:45 +0000
Message-ID: <46755.c421997092@nixpkgs.nixlore.dev>
In-Reply-To: <46755@nixpkgs.nixlore.dev>
References: <46755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46755#issuecomment-421997092
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46755&attempt_id=c68d61cc-8298-432d-b3ff-c1cd32419cb5)

Attempted: arcanist

Partial log (click to expand)
```
/nix/store/5m4l7lr6n0742l4wjvsmj4rp3pcnkdzb-arcanist-20180916/libexec/libphutil/scripts/example/subworkflow.php: interpreter directive changed from "/usr/bin/env php" to "/nix/store/rn16hz5rzy5rniknwkqnlxykljfmbv18-php-7.2.10/bin/php"
/nix/store/5m4l7lr6n0742l4wjvsmj4rp3pcnkdzb-arcanist-20180916/libexec/libphutil/scripts/example/calculator.php: interpreter directive changed from "/usr/bin/env php" to "/nix/store/rn16hz5rzy5rniknwkqnlxykljfmbv18-php-7.2.10/bin/php"
/nix/store/5m4l7lr6n0742l4wjvsmj4rp3pcnkdzb-arcanist-20180916/libexec/libphutil/scripts/daemon/torture/resist-death.php: interpreter directive changed from "/usr/bin/env php" to "/nix/store/rn16hz5rzy5rniknwkqnlxykljfmbv18-php-7.2.10/bin/php"
/nix/store/5m4l7lr6n0742l4wjvsmj4rp3pcnkdzb-arcanist-20180916/libexec/libphutil/scripts/daemon/launch_daemon.php: interpreter directive changed from "/usr/bin/env php" to "/nix/store/rn16hz5rzy5rniknwkqnlxykljfmbv18-php-7.2.10/bin/php"
/nix/store/5m4l7lr6n0742l4wjvsmj4rp3pcnkdzb-arcanist-20180916/libexec/libphutil/scripts/daemon/exec/exec_daemon.php: interpreter directive changed from "/usr/bin/env php" to "/nix/store/rn16hz5rzy5rniknwkqnlxykljfmbv18-php-7.2.10/bin/php"
/nix/store/5m4l7lr6n0742l4wjvsmj4rp3pcnkdzb-arcanist-20180916/libexec/libphutil/scripts/build_xhpast.php: interpreter directive changed from "/usr/bin/env php" to "/nix/store/rn16hz5rzy5rniknwkqnlxykljfmbv18-php-7.2.10/bin/php"
checking for references to /build in /nix/store/5m4l7lr6n0742l4wjvsmj4rp3pcnkdzb-arcanist-20180916...
wrong ELF type
wrong ELF type
/nix/store/5m4l7lr6n0742l4wjvsmj4rp3pcnkdzb-arcanist-20180916
```
