From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gauge: 0.9.6 -> 0.9.7
Date: Sun, 11 Mar 2018 17:23:35 +0000
Message-ID: <36805.c372132475@nixpkgs.nixlore.dev>
In-Reply-To: <36805@nixpkgs.nixlore.dev>
References: <36805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36805#issuecomment-372132475
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36805&attempt_id=19d9d4fe-5501-49b4-a337-68b1329a2cbf)

Attempted: gauge

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/779c25b7bvwksckgjicnav1s5fn2clz3-gauge-0.9.7-bin
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/85izhpii5vzi7w5pkkkd1rbm97ffzp97-gauge-0.9.7
/nix/store/85izhpii5vzi7w5pkkkd1rbm97ffzp97-gauge-0.9.7/share/go/src/github.com/getgauge/gauge/build/mkdeb.sh: interpreter directive changed from "/bin/bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/85izhpii5vzi7w5pkkkd1rbm97ffzp97-gauge-0.9.7/share/go/src/github.com/getgauge/gauge/build/mkrpm.sh: interpreter directive changed from "/bin/bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/85izhpii5vzi7w5pkkkd1rbm97ffzp97-gauge-0.9.7/share/go/src/github.com/getgauge/gauge/build/package.sh: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/85izhpii5vzi7w5pkkkd1rbm97ffzp97-gauge-0.9.7/share/go/src/github.com/getgauge/gauge/build/publish_nightly_to_bintray.sh: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/85izhpii5vzi7w5pkkkd1rbm97ffzp97-gauge-0.9.7/share/go/src/github.com/getgauge/gauge/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/85izhpii5vzi7w5pkkkd1rbm97ffzp97-gauge-0.9.7/share/go/src/github.com/getgauge/gauge/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/779c25b7bvwksckgjicnav1s5fn2clz3-gauge-0.9.7-bin
```
