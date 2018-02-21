From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update Mozilla sops to the latest version
Date: Wed, 21 Feb 2018 16:41:08 +0000
Message-ID: <35277.c367388932@nixpkgs.nixlore.dev>
In-Reply-To: <35277@nixpkgs.nixlore.dev>
References: <35277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35277#issuecomment-367388932
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35277&attempt_id=17d70975-d8cf-4963-af28-20b90d37c542)

Partial log (click to expand)
```
/nix/store/zffjpl1084ilm9z75dp19ijsi1dnk6ix-sops-3.0.2/share/go/src/go.mozilla.org/sops/vendor/github.com/smartystreets/gunit/Makefile: interpreter directive changed from "/usr/bin/make -f" to "/nix/store/qgcjwcqi7h8br5ka34m77gkdgnr618xg-gnumake-4.2.1/bin/make -f"
/nix/store/zffjpl1084ilm9z75dp19ijsi1dnk6ix-sops-3.0.2/share/go/src/go.mozilla.org/sops/vendor/github.com/golang/protobuf/ptypes/regen.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/fcxliihmhm2ak9z4890gk0qw63zsbrcx-bash-4.4-p12/bin/bash -e"
/nix/store/zffjpl1084ilm9z75dp19ijsi1dnk6ix-sops-3.0.2/share/go/src/go.mozilla.org/sops/bin/ci/deploy_dockerhub.sh: interpreter directive changed from "/bin/bash" to "/nix/store/fcxliihmhm2ak9z4890gk0qw63zsbrcx-bash-4.4-p12/bin/bash"
/nix/store/zffjpl1084ilm9z75dp19ijsi1dnk6ix-sops-3.0.2/share/go/src/go.mozilla.org/sops/examples/all_in_one/bin/decrypt-config.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/fcxliihmhm2ak9z4890gk0qw63zsbrcx-bash-4.4-p12/bin/bash"
/nix/store/zffjpl1084ilm9z75dp19ijsi1dnk6ix-sops-3.0.2/share/go/src/go.mozilla.org/sops/examples/all_in_one/bin/edit-config-file.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/fcxliihmhm2ak9z4890gk0qw63zsbrcx-bash-4.4-p12/bin/bash"
/nix/store/zffjpl1084ilm9z75dp19ijsi1dnk6ix-sops-3.0.2/share/go/src/go.mozilla.org/sops/examples/per_file/bin/decrypt-config.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/fcxliihmhm2ak9z4890gk0qw63zsbrcx-bash-4.4-p12/bin/bash"
/nix/store/zffjpl1084ilm9z75dp19ijsi1dnk6ix-sops-3.0.2/share/go/src/go.mozilla.org/sops/examples/per_file/bin/edit-config-file.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/fcxliihmhm2ak9z4890gk0qw63zsbrcx-bash-4.4-p12/bin/bash"
/nix/store/zffjpl1084ilm9z75dp19ijsi1dnk6ix-sops-3.0.2/share/go/src/go.mozilla.org/sops/test.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/fcxliihmhm2ak9z4890gk0qw63zsbrcx-bash-4.4-p12/bin/bash"
checking for references to /tmp/nix-build-sops-3.0.2.drv-0 in /nix/store/zffjpl1084ilm9z75dp19ijsi1dnk6ix-sops-3.0.2...
/nix/store/vv523ydbp2fv3asslg3xwddlsg7r5p8b-sops-3.0.2-bin
```
