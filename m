From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim-plugins: ale: 2017-12-04 -> 2018-02-25
Date: Tue, 27 Feb 2018 11:54:53 +0000
Message-ID: <35837.c368849982@nixpkgs.nixlore.dev>
In-Reply-To: <35837@nixpkgs.nixlore.dev>
References: <35837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35837#issuecomment-368849982
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35837&attempt_id=3aa92f56-619a-4b6e-af28-e28b0276c367)

Partial log (click to expand)
```
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/xrpsa1c6kafap0ccrkygg09hpb087pjk-vimplugin-ale-2018-02-25
/nix/store/xrpsa1c6kafap0ccrkygg09hpb087pjk-vimplugin-ale-2018-02-25/share/vim-plugins/ale/run-tests: interpreter directive changed from "/bin/bash -eu" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash -eu"
/nix/store/xrpsa1c6kafap0ccrkygg09hpb087pjk-vimplugin-ale-2018-02-25/share/vim-plugins/ale/test/script/check-supported-tools-tables: interpreter directive changed from "/bin/bash -eu" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash -eu"
/nix/store/xrpsa1c6kafap0ccrkygg09hpb087pjk-vimplugin-ale-2018-02-25/share/vim-plugins/ale/test/script/check-toc: interpreter directive changed from "/bin/bash -eu" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash -eu"
/nix/store/xrpsa1c6kafap0ccrkygg09hpb087pjk-vimplugin-ale-2018-02-25/share/vim-plugins/ale/test/script/custom-checks: interpreter directive changed from "/bin/bash -eu" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash -eu"
/nix/store/xrpsa1c6kafap0ccrkygg09hpb087pjk-vimplugin-ale-2018-02-25/share/vim-plugins/ale/test/script/custom-linting-rules: interpreter directive changed from "/bin/bash -eu" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash -eu"
/nix/store/xrpsa1c6kafap0ccrkygg09hpb087pjk-vimplugin-ale-2018-02-25/share/vim-plugins/ale/test/script/run-vader-tests: interpreter directive changed from "/bin/bash -eu" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash -eu"
/nix/store/xrpsa1c6kafap0ccrkygg09hpb087pjk-vimplugin-ale-2018-02-25/share/vim-plugins/ale/test/script/run-vint: interpreter directive changed from "/bin/bash -eu" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash -eu"
/nix/store/xrpsa1c6kafap0ccrkygg09hpb087pjk-vimplugin-ale-2018-02-25
```
