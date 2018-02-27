From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim-plugins: ale: 2017-12-04 -> 2018-02-25
Date: Tue, 27 Feb 2018 11:55:08 +0000
Message-ID: <35837.c368850053@nixpkgs.nixlore.dev>
In-Reply-To: <35837@nixpkgs.nixlore.dev>
References: <35837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35837#issuecomment-368850053
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35837&attempt_id=4408852a-c928-4ad1-946c-c82ceec0b11a)

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/90p4z08xwxd0bbc1kw3lvcprw7clfmvd-vimplugin-ale-2018-02-25
/nix/store/90p4z08xwxd0bbc1kw3lvcprw7clfmvd-vimplugin-ale-2018-02-25/share/vim-plugins/ale/test/script/custom-checks: interpreter directive changed from "/bin/bash -eu" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash -eu"
/nix/store/90p4z08xwxd0bbc1kw3lvcprw7clfmvd-vimplugin-ale-2018-02-25/share/vim-plugins/ale/test/script/custom-linting-rules: interpreter directive changed from "/bin/bash -eu" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash -eu"
/nix/store/90p4z08xwxd0bbc1kw3lvcprw7clfmvd-vimplugin-ale-2018-02-25/share/vim-plugins/ale/test/script/check-supported-tools-tables: interpreter directive changed from "/bin/bash -eu" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash -eu"
/nix/store/90p4z08xwxd0bbc1kw3lvcprw7clfmvd-vimplugin-ale-2018-02-25/share/vim-plugins/ale/test/script/run-vint: interpreter directive changed from "/bin/bash -eu" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash -eu"
/nix/store/90p4z08xwxd0bbc1kw3lvcprw7clfmvd-vimplugin-ale-2018-02-25/share/vim-plugins/ale/test/script/run-vader-tests: interpreter directive changed from "/bin/bash -eu" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash -eu"
/nix/store/90p4z08xwxd0bbc1kw3lvcprw7clfmvd-vimplugin-ale-2018-02-25/share/vim-plugins/ale/test/script/check-toc: interpreter directive changed from "/bin/bash -eu" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash -eu"
/nix/store/90p4z08xwxd0bbc1kw3lvcprw7clfmvd-vimplugin-ale-2018-02-25/share/vim-plugins/ale/run-tests: interpreter directive changed from "/bin/bash -eu" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash -eu"
checking for references to /tmp/nix-build-vimplugin-ale-2018-02-25.drv-0 in /nix/store/90p4z08xwxd0bbc1kw3lvcprw7clfmvd-vimplugin-ale-2018-02-25...
/nix/store/90p4z08xwxd0bbc1kw3lvcprw7clfmvd-vimplugin-ale-2018-02-25
```
