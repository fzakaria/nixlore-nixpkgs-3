From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim-plugins: ale: 2017-12-04 -> 2018-02-25
Date: Tue, 27 Feb 2018 15:06:28 +0000
Message-ID: <35837.c368908423@nixpkgs.nixlore.dev>
In-Reply-To: <35837@nixpkgs.nixlore.dev>
References: <35837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35837#issuecomment-368908423
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35837&attempt_id=3b0fb84f-d0dc-4435-a6db-81f1d403b127)

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/rpzbqkjzjbgy3b1x5vd45phrbixsm4cn-vimplugin-ale-2018-02-25
/nix/store/rpzbqkjzjbgy3b1x5vd45phrbixsm4cn-vimplugin-ale-2018-02-25/share/vim-plugins/ale/test/script/run-vint: interpreter directive changed from "/bin/bash -eu" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash -eu"
/nix/store/rpzbqkjzjbgy3b1x5vd45phrbixsm4cn-vimplugin-ale-2018-02-25/share/vim-plugins/ale/test/script/run-vader-tests: interpreter directive changed from "/bin/bash -eu" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash -eu"
/nix/store/rpzbqkjzjbgy3b1x5vd45phrbixsm4cn-vimplugin-ale-2018-02-25/share/vim-plugins/ale/test/script/custom-linting-rules: interpreter directive changed from "/bin/bash -eu" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash -eu"
/nix/store/rpzbqkjzjbgy3b1x5vd45phrbixsm4cn-vimplugin-ale-2018-02-25/share/vim-plugins/ale/test/script/custom-checks: interpreter directive changed from "/bin/bash -eu" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash -eu"
/nix/store/rpzbqkjzjbgy3b1x5vd45phrbixsm4cn-vimplugin-ale-2018-02-25/share/vim-plugins/ale/test/script/check-toc: interpreter directive changed from "/bin/bash -eu" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash -eu"
/nix/store/rpzbqkjzjbgy3b1x5vd45phrbixsm4cn-vimplugin-ale-2018-02-25/share/vim-plugins/ale/test/script/check-supported-tools-tables: interpreter directive changed from "/bin/bash -eu" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash -eu"
/nix/store/rpzbqkjzjbgy3b1x5vd45phrbixsm4cn-vimplugin-ale-2018-02-25/share/vim-plugins/ale/run-tests: interpreter directive changed from "/bin/bash -eu" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash -eu"
checking for references to /build in /nix/store/rpzbqkjzjbgy3b1x5vd45phrbixsm4cn-vimplugin-ale-2018-02-25...
/nix/store/rpzbqkjzjbgy3b1x5vd45phrbixsm4cn-vimplugin-ale-2018-02-25
```
