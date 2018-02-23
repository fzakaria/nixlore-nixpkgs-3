From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_monkeysphere:_wrap_the_monkeysphere_executable_?= =?utf-8?q?with_the_necessary_crypto_libraries_=E2=80=A6?=
Date: Fri, 23 Feb 2018 03:00:14 +0000
Message-ID: <35361.c367895476@nixpkgs.nixlore.dev>
In-Reply-To: <35361@nixpkgs.nixlore.dev>
References: <35361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35361#issuecomment-367895476
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35361&attempt_id=f7714ab6-43a3-4215-ab13-ee5582ae37db)

Partial log (click to expand)
```
/nix/store/w9aqjh3ramrib8spxjzpdbb1h6ir9c37-monkeysphere-0.37/bin/.monkeysphere-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/w9aqjh3ramrib8spxjzpdbb1h6ir9c37-monkeysphere-0.37/share/monkeysphere/keytrans: interpreter directive changed from "/usr/bin/perl" to "/nix/store/g1naqig0jxakwmf8688d95xfm8xch4dm-perl-5.24.3/bin/perl"
/nix/store/w9aqjh3ramrib8spxjzpdbb1h6ir9c37-monkeysphere-0.37/share/monkeysphere/checkperms: interpreter directive changed from "/usr/bin/perl" to "/nix/store/g1naqig0jxakwmf8688d95xfm8xch4dm-perl-5.24.3/bin/perl"
/nix/store/w9aqjh3ramrib8spxjzpdbb1h6ir9c37-monkeysphere-0.37/share/monkeysphere/common: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/w9aqjh3ramrib8spxjzpdbb1h6ir9c37-monkeysphere-0.37/share/monkeysphere/monkeysphere-authentication-keys-for-user: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/w9aqjh3ramrib8spxjzpdbb1h6ir9c37-monkeysphere-0.37/share/monkeysphere/transitions/0.28: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/w9aqjh3ramrib8spxjzpdbb1h6ir9c37-monkeysphere-0.37/share/monkeysphere/transitions/0.23: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/w9aqjh3ramrib8spxjzpdbb1h6ir9c37-monkeysphere-0.37...
moving /nix/store/w9aqjh3ramrib8spxjzpdbb1h6ir9c37-monkeysphere-0.37/sbin/* to /nix/store/w9aqjh3ramrib8spxjzpdbb1h6ir9c37-monkeysphere-0.37/bin
/nix/store/w9aqjh3ramrib8spxjzpdbb1h6ir9c37-monkeysphere-0.37
```
