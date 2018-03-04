From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] gnome3: semi-automated update
Date: Sun, 04 Mar 2018 21:10:58 +0000
Message-ID: <36309.c370264371@nixpkgs.nixlore.dev>
In-Reply-To: <36309@nixpkgs.nixlore.dev>
References: <36309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36309#issuecomment-370264371
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36309&attempt_id=1d6be48d-867f-457b-b4e6-9e1f723620f0)

Partial log (click to expand)
```
shrinking /nix/store/g8hgb5gi8jrfr4vlqi2l0ah8z0ypxssx-shotwell-0.27.4/lib/shotwell/plugins/builtin/libshotwell-transitions.so
shrinking /nix/store/g8hgb5gi8jrfr4vlqi2l0ah8z0ypxssx-shotwell-0.27.4/lib/shotwell/plugins/builtin/libshotwell-publishing-extras.so
shrinking /nix/store/g8hgb5gi8jrfr4vlqi2l0ah8z0ypxssx-shotwell-0.27.4/lib/shotwell/plugins/builtin/libshotwell-publishing.so
shrinking /nix/store/g8hgb5gi8jrfr4vlqi2l0ah8z0ypxssx-shotwell-0.27.4/lib/libshotwell-plugin-common.so.0.27.4
gzipping man pages under /nix/store/g8hgb5gi8jrfr4vlqi2l0ah8z0ypxssx-shotwell-0.27.4/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/g8hgb5gi8jrfr4vlqi2l0ah8z0ypxssx-shotwell-0.27.4/lib  /nix/store/g8hgb5gi8jrfr4vlqi2l0ah8z0ypxssx-shotwell-0.27.4/libexec  /nix/store/g8hgb5gi8jrfr4vlqi2l0ah8z0ypxssx-shotwell-0.27.4/bin 
patching script interpreter paths in /nix/store/g8hgb5gi8jrfr4vlqi2l0ah8z0ypxssx-shotwell-0.27.4
/nix/store/g8hgb5gi8jrfr4vlqi2l0ah8z0ypxssx-shotwell-0.27.4/libexec/shotwell/.shotwell-settings-migrator-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-shotwell-0.27.4.drv-0 in /nix/store/g8hgb5gi8jrfr4vlqi2l0ah8z0ypxssx-shotwell-0.27.4...
```
