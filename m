From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] galen: 2.3.6 -> 2.3.7
Date: Thu, 31 May 2018 03:15:54 +0000
Message-ID: <41296.c393388467@nixpkgs.nixlore.dev>
In-Reply-To: <41296@nixpkgs.nixlore.dev>
References: <41296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41296#issuecomment-393388467
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41296&attempt_id=c3a9e710-812a-44f2-aa05-518a72c38cc8)

Attempted: galen

Partial log (click to expand)
```
configuring
no configure script, doing nothing
building
installing
post-installation fixup
strip is /nix/store/r5mcn9vqq80v5pfqp45d7290cis7dwp4-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/aqsi5mblgqacshz6f7g7fm0p9wv0m19i-galen-2.3.7/bin
patching script interpreter paths in /nix/store/aqsi5mblgqacshz6f7g7fm0p9wv0m19i-galen-2.3.7
/nix/store/aqsi5mblgqacshz6f7g7fm0p9wv0m19i-galen-2.3.7/bin/galen: interpreter directive changed from "/bin/bash" to "/nix/store/i9g6883w05pyj9aa4sl8hn945qyy6j53-bash-4.4-p19/bin/bash"
/nix/store/aqsi5mblgqacshz6f7g7fm0p9wv0m19i-galen-2.3.7
```
