From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cantata: 2.2.0 -> 2.3.2
Date: Tue, 07 Aug 2018 22:13:33 +0000
Message-ID: <44514.c411220247@nixpkgs.nixlore.dev>
In-Reply-To: <44514@nixpkgs.nixlore.dev>
References: <44514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44514#issuecomment-411220247
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44514&attempt_id=3cd0ba15-75c5-49e4-9ec1-9ab9613bd69b)

Attempted: cantata

Partial log (click to expand)
```
shrinking /nix/store/8543nfgp6q69qqgf3lq9a84xj9bcbgxm-cantata-2.3.2/lib/cantata/cantata-replaygain
shrinking /nix/store/8543nfgp6q69qqgf3lq9a84xj9bcbgxm-cantata-2.3.2/bin/cantata
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8543nfgp6q69qqgf3lq9a84xj9bcbgxm-cantata-2.3.2/lib  /nix/store/8543nfgp6q69qqgf3lq9a84xj9bcbgxm-cantata-2.3.2/bin
patching script interpreter paths in /nix/store/8543nfgp6q69qqgf3lq9a84xj9bcbgxm-cantata-2.3.2
/nix/store/8543nfgp6q69qqgf3lq9a84xj9bcbgxm-cantata-2.3.2/share/cantata/scripts/cantata-remote: interpreter directive changed from "/bin/bash" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/8543nfgp6q69qqgf3lq9a84xj9bcbgxm-cantata-2.3.2...
postPatchMkspecs
postPatchMkspecs
/nix/store/8543nfgp6q69qqgf3lq9a84xj9bcbgxm-cantata-2.3.2
```
