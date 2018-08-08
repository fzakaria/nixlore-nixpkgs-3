From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtile: 0.11.1 -> 0.12.0
Date: Wed, 08 Aug 2018 10:24:45 +0000
Message-ID: <44702.c411359920@nixpkgs.nixlore.dev>
In-Reply-To: <44702@nixpkgs.nixlore.dev>
References: <44702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44702#issuecomment-411359920
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44702&attempt_id=9ab204b0-79b8-4830-b043-1eb1c49071fc)

Attempted: qtile

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/h82ws654nb1f0w7fwxhxq1a3fka8kkby-qtile-0.12.0
/nix/store/h82ws654nb1f0w7fwxhxq1a3fka8kkby-qtile-0.12.0/bin/dqtile-cmd: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/6vqgi9d49smsbr2qxra52yhipg0yxf9f-bash-4.4-p23/bin/bash"
/nix/store/h82ws654nb1f0w7fwxhxq1a3fka8kkby-qtile-0.12.0/bin/iqshell: interpreter directive changed from "/bin/sh" to "/nix/store/6vqgi9d49smsbr2qxra52yhipg0yxf9f-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/h82ws654nb1f0w7fwxhxq1a3fka8kkby-qtile-0.12.0...
wrapping `/nix/store/h82ws654nb1f0w7fwxhxq1a3fka8kkby-qtile-0.12.0/bin/.qtile-wrapped'...
wrapping `/nix/store/h82ws654nb1f0w7fwxhxq1a3fka8kkby-qtile-0.12.0/bin/qtile-cmd'...
wrapping `/nix/store/h82ws654nb1f0w7fwxhxq1a3fka8kkby-qtile-0.12.0/bin/qtile-run'...
wrapping `/nix/store/h82ws654nb1f0w7fwxhxq1a3fka8kkby-qtile-0.12.0/bin/qshell'...
wrapping `/nix/store/h82ws654nb1f0w7fwxhxq1a3fka8kkby-qtile-0.12.0/bin/qtile-top'...
/nix/store/h82ws654nb1f0w7fwxhxq1a3fka8kkby-qtile-0.12.0
```
