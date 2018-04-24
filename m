From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telegraf: 1.5.3 -> 1.6.1
Date: Tue, 24 Apr 2018 10:27:57 +0000
Message-ID: <39401.c383883084@nixpkgs.nixlore.dev>
In-Reply-To: <39401@nixpkgs.nixlore.dev>
References: <39401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39401#issuecomment-383883084
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39401&attempt_id=01495169-ca0f-446e-b694-ab70336de67e)

Attempted: telegraf

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/imzmqyixrdh1ypb19hhhh36sk11zz1gc-telegraf-1.6.1-bin/bin
patching script interpreter paths in /nix/store/imzmqyixrdh1ypb19hhhh36sk11zz1gc-telegraf-1.6.1-bin
checking for references to /build in /nix/store/imzmqyixrdh1ypb19hhhh36sk11zz1gc-telegraf-1.6.1-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/xkiq1m5ln095l579qjd3q9bfp4m8jch7-telegraf-1.6.1
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/xkiq1m5ln095l579qjd3q9bfp4m8jch7-telegraf-1.6.1
/nix/store/xkiq1m5ln095l579qjd3q9bfp4m8jch7-telegraf-1.6.1/share/go/src/github.com/influxdata/telegraf/scripts/init.sh: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
/nix/store/xkiq1m5ln095l579qjd3q9bfp4m8jch7-telegraf-1.6.1/share/go/src/github.com/influxdata/telegraf/scripts/release.sh: interpreter directive changed from "/bin/bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/xkiq1m5ln095l579qjd3q9bfp4m8jch7-telegraf-1.6.1...
/nix/store/imzmqyixrdh1ypb19hhhh36sk11zz1gc-telegraf-1.6.1-bin
```
