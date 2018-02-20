From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] racerd: 2017-02-17 -> 2017-09-15
Date: Tue, 20 Feb 2018 18:33:05 +0000
Message-ID: <35228.c367073996@nixpkgs.nixlore.dev>
In-Reply-To: <35228@nixpkgs.nixlore.dev>
References: <35228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35228#issuecomment-367073996
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35228&attempt_id=69cb1b4d-6fb4-44ef-a9a4-7414a0fa64bb)

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/4wjraac6h4k5mlfgyp7hvbwgz4856d92-ycmd-2017-11-05
/nix/store/4wjraac6h4k5mlfgyp7hvbwgz4856d92-ycmd-2017-11-05/lib/ycmd/third_party/python-future/check_rst.sh: interpreter directive changed from "/bin/sh" to "/nix/store/fcxliihmhm2ak9z4890gk0qw63zsbrcx-bash-4.4-p12/bin/sh"
/nix/store/4wjraac6h4k5mlfgyp7hvbwgz4856d92-ycmd-2017-11-05/lib/ycmd/third_party/JediHTTP/vendor/bottle/test/travis_setup.sh: interpreter directive changed from "/bin/bash" to "/nix/store/fcxliihmhm2ak9z4890gk0qw63zsbrcx-bash-4.4-p12/bin/bash"
/nix/store/4wjraac6h4k5mlfgyp7hvbwgz4856d92-ycmd-2017-11-05/lib/ycmd/third_party/JediHTTP/vendor/bottle/docs/_locale/update.sh: interpreter directive changed from "/bin/bash" to "/nix/store/fcxliihmhm2ak9z4890gk0qw63zsbrcx-bash-4.4-p12/bin/bash"
/nix/store/4wjraac6h4k5mlfgyp7hvbwgz4856d92-ycmd-2017-11-05/lib/ycmd/third_party/JediHTTP/vendor/parso/deploy-master.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/fcxliihmhm2ak9z4890gk0qw63zsbrcx-bash-4.4-p12/bin/bash"
/nix/store/4wjraac6h4k5mlfgyp7hvbwgz4856d92-ycmd-2017-11-05/lib/ycmd/third_party/bottle/test/travis_setup.sh: interpreter directive changed from "/bin/bash" to "/nix/store/fcxliihmhm2ak9z4890gk0qw63zsbrcx-bash-4.4-p12/bin/bash"
/nix/store/4wjraac6h4k5mlfgyp7hvbwgz4856d92-ycmd-2017-11-05/lib/ycmd/third_party/bottle/docs/_locale/update.sh: interpreter directive changed from "/bin/bash" to "/nix/store/fcxliihmhm2ak9z4890gk0qw63zsbrcx-bash-4.4-p12/bin/bash"
checking for references to /tmp/nix-build-ycmd-2017-11-05.drv-0 in /nix/store/4wjraac6h4k5mlfgyp7hvbwgz4856d92-ycmd-2017-11-05...
/nix/store/sfqhcyvhw9rlaxxlk00qc3zvd0bs94v2-racerd-2017-09-15
/nix/store/4wjraac6h4k5mlfgyp7hvbwgz4856d92-ycmd-2017-11-05
```
