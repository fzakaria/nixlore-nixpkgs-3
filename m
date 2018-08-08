From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skim: 0.5.0 -> 0.5.1
Date: Wed, 08 Aug 2018 09:57:32 +0000
Message-ID: <44700.c411352968@nixpkgs.nixlore.dev>
In-Reply-To: <44700@nixpkgs.nixlore.dev>
References: <44700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44700#issuecomment-411352968
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44700&attempt_id=f5c57046-df5b-4915-9588-335ded0b819b)

Attempted: skim

Partial log (click to expand)
```
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fyv7la1nycf726yb08wk6pp78rgjaicl-skim-0.5.1/bin
patching script interpreter paths in /nix/store/fyv7la1nycf726yb08wk6pp78rgjaicl-skim-0.5.1
/nix/store/fyv7la1nycf726yb08wk6pp78rgjaicl-skim-0.5.1/bin/sk-tmux: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/fyv7la1nycf726yb08wk6pp78rgjaicl-skim-0.5.1...
shrinking RPATHs of ELF executables and libraries in /nix/store/c6s2ygxzk4afd15f1dj45hlkz4d09jsr-skim-0.5.1-vim
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/c6s2ygxzk4afd15f1dj45hlkz4d09jsr-skim-0.5.1-vim
checking for references to /build in /nix/store/c6s2ygxzk4afd15f1dj45hlkz4d09jsr-skim-0.5.1-vim...
/nix/store/fyv7la1nycf726yb08wk6pp78rgjaicl-skim-0.5.1
```
