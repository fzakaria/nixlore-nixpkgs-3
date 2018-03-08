From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cairo: 1.14.10 -> 1.14.12
Date: Thu, 08 Mar 2018 15:35:55 +0000
Message-ID: <36487.c371523796@nixpkgs.nixlore.dev>
In-Reply-To: <36487@nixpkgs.nixlore.dev>
References: <36487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36487#issuecomment-371523796
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36487&attempt_id=0301c808-0568-4b58-a3a6-f74f64bf8575)

Partial log (click to expand)
```
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/8kcdw4ihi2csy9vlkwvz076dvmczx64i-cairo-1.14.12/lib
patching script interpreter paths in /nix/store/8kcdw4ihi2csy9vlkwvz076dvmczx64i-cairo-1.14.12
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/yvn286imzjipvyn659r2fr4j8akicn3z-cairo-1.14.12-dev/lib  /nix/store/yvn286imzjipvyn659r2fr4j8akicn3z-cairo-1.14.12-dev/bin
patching script interpreter paths in /nix/store/yvn286imzjipvyn659r2fr4j8akicn3z-cairo-1.14.12-dev
/nix/store/yvn286imzjipvyn659r2fr4j8akicn3z-cairo-1.14.12-dev/bin/cairo-trace: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/7fy4p7p8d2d7wa1kswd5p8ag965lsxf1-cairo-1.14.12-devdoc
/nix/store/8kcdw4ihi2csy9vlkwvz076dvmczx64i-cairo-1.14.12
```
