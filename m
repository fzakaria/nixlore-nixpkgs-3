From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cht-sh: init at unstable-2018-11-02
Date: Fri, 30 Nov 2018 08:35:27 +0000
Message-ID: <51236.c443130560@nixpkgs.nixlore.dev>
In-Reply-To: <51236@nixpkgs.nixlore.dev>
References: <51236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51236#issuecomment-443130560
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51236&attempt_id=04841542-6e0f-4038-8f13-51c1c49686ad)

Attempted: cht-sh

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/i4glfyjcid4xnj37h709lcrkch2xcp7h-cht.sh-unstable-2018-11-02
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/i4glfyjcid4xnj37h709lcrkch2xcp7h-cht.sh-unstable-2018-11-02/bin
patching script interpreter paths in /nix/store/i4glfyjcid4xnj37h709lcrkch2xcp7h-cht.sh-unstable-2018-11-02
/nix/store/i4glfyjcid4xnj37h709lcrkch2xcp7h-cht.sh-unstable-2018-11-02/bin/.cht.sh-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/yal8k8rgbaj8p9vi08q1kh21ls0ndq95-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/i4glfyjcid4xnj37h709lcrkch2xcp7h-cht.sh-unstable-2018-11-02...
/nix/store/i4glfyjcid4xnj37h709lcrkch2xcp7h-cht.sh-unstable-2018-11-02
```
