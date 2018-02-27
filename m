From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] galen: 2.3.0 -> 2.3.6
Date: Tue, 27 Feb 2018 02:39:43 +0000
Message-ID: <35699.c368727085@nixpkgs.nixlore.dev>
In-Reply-To: <35699@nixpkgs.nixlore.dev>
References: <35699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35699#issuecomment-368727085
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35699&attempt_id=18d93aa3-d8a6-4e4f-9831-4b9789275f68)

Partial log (click to expand)
```
configuring
no configure script, doing nothing
building
installing
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/khlkh25zfdy5r9f1s6g9id46zciw678c-galen-2.3.6/bin
patching script interpreter paths in /nix/store/khlkh25zfdy5r9f1s6g9id46zciw678c-galen-2.3.6
/nix/store/khlkh25zfdy5r9f1s6g9id46zciw678c-galen-2.3.6/bin/galen: interpreter directive changed from "/bin/bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/khlkh25zfdy5r9f1s6g9id46zciw678c-galen-2.3.6
```
