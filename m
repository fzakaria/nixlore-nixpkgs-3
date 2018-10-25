From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weechat: 2.2 -> 2.3
Date: Thu, 25 Oct 2018 12:05:16 +0000
Message-ID: <49097.c433024471@nixpkgs.nixlore.dev>
In-Reply-To: <49097@nixpkgs.nixlore.dev>
References: <49097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49097#issuecomment-433024471
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49097&attempt_id=ff3779f6-34a4-4ef0-ab66-a4ad2c194250)

Attempted: weechat

Partial log (click to expand)
```
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jhjlg1irzgj9xlvhhax8v567nmf5xq8f-weechat-2.3-python/lib
patching script interpreter paths in /nix/store/jhjlg1irzgj9xlvhhax8v567nmf5xq8f-weechat-2.3-python
checking for references to /build in /nix/store/jhjlg1irzgj9xlvhhax8v567nmf5xq8f-weechat-2.3-python...
building '/nix/store/943a6sz9gg7r2a79irg35mvfs9x5k0q7-weechat-plugins.drv'...
building '/nix/store/qabc05rgwjqv7k45j9di1hgmrd0j1rhd-weechat-headless.drv'...
building '/nix/store/2n346a5rayiincchk2z0y9kykb4dh6fp-weechat.drv'...
building '/nix/store/x2n1cldsvqyhimnb66kql9w5jnv4m7ln-weechat-bin-env-2.3.drv'...
created 2 symlinks in user environment
/nix/store/hxyi4nv8kyfpj8d9pys6kpp00lv7ni04-weechat-bin-env-2.3
```
