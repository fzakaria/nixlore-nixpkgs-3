From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] guile: Backport cross fixes
Date: Sun, 13 May 2018 16:06:37 +0000
Message-ID: <40445.c388637562@nixpkgs.nixlore.dev>
In-Reply-To: <40445@nixpkgs.nixlore.dev>
References: <40445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40445#issuecomment-388637562
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40445&attempt_id=9ac7deea-46af-43ab-924e-6ff28f6fae6c)

Attempted: guile

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/6g8r311qbk354zjy77cbsasrbzsclysb-guile-2.2.3
/nix/store/6g8r311qbk354zjy77cbsasrbzsclysb-guile-2.2.3/bin/.guile-snarf-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/h6815iv0gcn7hq1nk6qc1rzsv7x9gcz7-bash-4.4-p12/bin/sh"
/nix/store/6g8r311qbk354zjy77cbsasrbzsclysb-guile-2.2.3/bin/guild: interpreter directive changed from "/bin/sh" to "/nix/store/h6815iv0gcn7hq1nk6qc1rzsv7x9gcz7-bash-4.4-p12/bin/sh"
/nix/store/6g8r311qbk354zjy77cbsasrbzsclysb-guile-2.2.3/bin/guile-config: interpreter directive changed from "/bin/sh" to "/nix/store/h6815iv0gcn7hq1nk6qc1rzsv7x9gcz7-bash-4.4-p12/bin/sh"
strip is /nix/store/fzixki6zkmy20iphspkriknmvv0rfcg7-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/dd9icm49ymhh3lq46dca1znsp99qz09r-guile-2.2.3-dev/lib
patching script interpreter paths in /nix/store/dd9icm49ymhh3lq46dca1znsp99qz09r-guile-2.2.3-dev
strip is /nix/store/fzixki6zkmy20iphspkriknmvv0rfcg7-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/qz35d7nm1izc5kc1fms7sahib95ri6f2-guile-2.2.3-info
/nix/store/6g8r311qbk354zjy77cbsasrbzsclysb-guile-2.2.3
```
