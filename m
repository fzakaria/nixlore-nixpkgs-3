From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: 0.0.20180625 -> 0.0.20180708
Date: Wed, 11 Jul 2018 08:33:15 +0000
Message-ID: <43318.c404089283@nixpkgs.nixlore.dev>
In-Reply-To: <43318@nixpkgs.nixlore.dev>
References: <43318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43318#issuecomment-404089283
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43318&attempt_id=b0428431-e172-4c3a-b007-9f801c880850)

Attempted: wireguard-tools

Partial log (click to expand)
```
install: creating directory '/nix/store/yn9rwr1pc2q7b4g7fhv8dcqjmn4h3z7n-wireguard-tools-0.0.20180708//lib/systemd'
install: creating directory '/nix/store/yn9rwr1pc2q7b4g7fhv8dcqjmn4h3z7n-wireguard-tools-0.0.20180708//lib/systemd/system'
'systemd/wg-quick@.service' -> '/nix/store/yn9rwr1pc2q7b4g7fhv8dcqjmn4h3z7n-wireguard-tools-0.0.20180708//lib/systemd/system/wg-quick@.service'
post-installation fixup
gzipping man pages under /nix/store/yn9rwr1pc2q7b4g7fhv8dcqjmn4h3z7n-wireguard-tools-0.0.20180708/share/man/
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/yn9rwr1pc2q7b4g7fhv8dcqjmn4h3z7n-wireguard-tools-0.0.20180708/lib  /nix/store/yn9rwr1pc2q7b4g7fhv8dcqjmn4h3z7n-wireguard-tools-0.0.20180708/bin
patching script interpreter paths in /nix/store/yn9rwr1pc2q7b4g7fhv8dcqjmn4h3z7n-wireguard-tools-0.0.20180708
/nix/store/yn9rwr1pc2q7b4g7fhv8dcqjmn4h3z7n-wireguard-tools-0.0.20180708/bin/wg-quick: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash"
/nix/store/yn9rwr1pc2q7b4g7fhv8dcqjmn4h3z7n-wireguard-tools-0.0.20180708
```
