From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocserv: init at 0.12.1
Date: Mon, 02 Jul 2018 14:40:25 +0000
Message-ID: <42871.c401828275@nixpkgs.nixlore.dev>
In-Reply-To: <42871@nixpkgs.nixlore.dev>
References: <42871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42871#issuecomment-401828275
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42871&attempt_id=1989c462-901e-43c5-a760-da8943535c65)

Attempted: ocserv

Partial log (click to expand)
```
shrinking /nix/store/s56f1b250nk8jq1149yqyfk6y850p9vx-ocserv-0.12.1/bin/ocpasswd
shrinking /nix/store/s56f1b250nk8jq1149yqyfk6y850p9vx-ocserv-0.12.1/sbin/ocserv
gzipping man pages under /nix/store/s56f1b250nk8jq1149yqyfk6y850p9vx-ocserv-0.12.1/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/s56f1b250nk8jq1149yqyfk6y850p9vx-ocserv-0.12.1/lib  /nix/store/s56f1b250nk8jq1149yqyfk6y850p9vx-ocserv-0.12.1/bin  /nix/store/s56f1b250nk8jq1149yqyfk6y850p9vx-ocserv-0.12.1/sbin
patching script interpreter paths in /nix/store/s56f1b250nk8jq1149yqyfk6y850p9vx-ocserv-0.12.1
/nix/store/s56f1b250nk8jq1149yqyfk6y850p9vx-ocserv-0.12.1/bin/ocserv-fw: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/s56f1b250nk8jq1149yqyfk6y850p9vx-ocserv-0.12.1...
moving /nix/store/s56f1b250nk8jq1149yqyfk6y850p9vx-ocserv-0.12.1/sbin/* to /nix/store/s56f1b250nk8jq1149yqyfk6y850p9vx-ocserv-0.12.1/bin
/nix/store/s56f1b250nk8jq1149yqyfk6y850p9vx-ocserv-0.12.1
```
