From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_monkeysphere:_wrap_the_monkeysphere_executable_?= =?utf-8?q?with_the_necessary_crypto_libraries_=E2=80=A6?=
Date: Fri, 23 Feb 2018 03:00:13 +0000
Message-ID: <35361.c367895472@nixpkgs.nixlore.dev>
In-Reply-To: <35361@nixpkgs.nixlore.dev>
References: <35361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35361#issuecomment-367895472
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35361&attempt_id=6f03b848-680c-4d7c-ab2c-7cdc131c871c)

Partial log (click to expand)
```
/nix/store/bklpdlc7zyc0vcs2j3v0dsc4j9qvqwv3-monkeysphere-0.37/sbin/monkeysphere-authentication: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/bklpdlc7zyc0vcs2j3v0dsc4j9qvqwv3-monkeysphere-0.37/sbin/monkeysphere-host: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/bklpdlc7zyc0vcs2j3v0dsc4j9qvqwv3-monkeysphere-0.37/share/monkeysphere/checkperms: interpreter directive changed from "/usr/bin/perl" to "/nix/store/zdy8xlih8znc7kkgdwhsih504hy8c8w0-perl-5.24.3/bin/perl"
/nix/store/bklpdlc7zyc0vcs2j3v0dsc4j9qvqwv3-monkeysphere-0.37/share/monkeysphere/common: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/bklpdlc7zyc0vcs2j3v0dsc4j9qvqwv3-monkeysphere-0.37/share/monkeysphere/keytrans: interpreter directive changed from "/usr/bin/perl" to "/nix/store/zdy8xlih8znc7kkgdwhsih504hy8c8w0-perl-5.24.3/bin/perl"
/nix/store/bklpdlc7zyc0vcs2j3v0dsc4j9qvqwv3-monkeysphere-0.37/share/monkeysphere/monkeysphere-authentication-keys-for-user: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/bklpdlc7zyc0vcs2j3v0dsc4j9qvqwv3-monkeysphere-0.37/share/monkeysphere/transitions/0.23: interpreter directive changed from "/bin/bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/bklpdlc7zyc0vcs2j3v0dsc4j9qvqwv3-monkeysphere-0.37/share/monkeysphere/transitions/0.28: interpreter directive changed from "/bin/bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
moving /nix/store/bklpdlc7zyc0vcs2j3v0dsc4j9qvqwv3-monkeysphere-0.37/sbin/* to /nix/store/bklpdlc7zyc0vcs2j3v0dsc4j9qvqwv3-monkeysphere-0.37/bin
/nix/store/bklpdlc7zyc0vcs2j3v0dsc4j9qvqwv3-monkeysphere-0.37
```
