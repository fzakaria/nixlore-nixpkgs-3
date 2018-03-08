From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] global: 6.5.7 -> 6.6.2
Date: Thu, 08 Mar 2018 18:23:54 +0000
Message-ID: <36547.c371577315@nixpkgs.nixlore.dev>
In-Reply-To: <36547@nixpkgs.nixlore.dev>
References: <36547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36547#issuecomment-371577315
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36547&attempt_id=7fa53874-51c4-4e06-a361-6e0ee9fb8d16)

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/s02azcrmg17pc59zcri40x3v9mkl13x8-global-6.6.2/lib  /nix/store/s02azcrmg17pc59zcri40x3v9mkl13x8-global-6.6.2/bin
patching script interpreter paths in /nix/store/s02azcrmg17pc59zcri40x3v9mkl13x8-global-6.6.2
/nix/store/s02azcrmg17pc59zcri40x3v9mkl13x8-global-6.6.2/bin/globash: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/s02azcrmg17pc59zcri40x3v9mkl13x8-global-6.6.2/bin/htags-server: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/s02azcrmg17pc59zcri40x3v9mkl13x8-global-6.6.2/share/gtags/script/global-client: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/s02azcrmg17pc59zcri40x3v9mkl13x8-global-6.6.2/share/gtags/script/gtags-client: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/s02azcrmg17pc59zcri40x3v9mkl13x8-global-6.6.2/share/gtags/script/less-global: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/s02azcrmg17pc59zcri40x3v9mkl13x8-global-6.6.2/share/gtags/script/elvis-global: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/s02azcrmg17pc59zcri40x3v9mkl13x8-global-6.6.2/share/gtags/script/htags-client: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/s02azcrmg17pc59zcri40x3v9mkl13x8-global-6.6.2
```
