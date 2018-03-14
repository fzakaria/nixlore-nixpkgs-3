From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gllvm: init at 2018-02-09
Date: Wed, 14 Mar 2018 20:10:41 +0000
Message-ID: <37016.c373158284@nixpkgs.nixlore.dev>
In-Reply-To: <37016@nixpkgs.nixlore.dev>
References: <37016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37016#issuecomment-373158284
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37016&attempt_id=507984d2-0679-43dd-8bd5-7c62eabdbdca)

Attempted: gllvm

Partial log (click to expand)
```
/private/tmp/nix-build-gllvm-2018-02-09.drv-0/go /private/tmp/nix-build-gllvm-2018-02-09.drv-0
/private/tmp/nix-build-gllvm-2018-02-09.drv-0
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/38qz3azylvmir7jbkni1hvk9w20wvipn-gllvm-2018-02-09-bin/bin
patching script interpreter paths in /nix/store/38qz3azylvmir7jbkni1hvk9w20wvipn-gllvm-2018-02-09-bin
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/4bn1prc535h9si7p27qcjnmci3q33xil-gllvm-2018-02-09
/nix/store/4bn1prc535h9si7p27qcjnmci3q33xil-gllvm-2018-02-09/share/go/src/github.com/SRI-CSL/gllvm/.travis/test.sh: interpreter directive changed from "/bin/bash -x" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash -x"
/nix/store/38qz3azylvmir7jbkni1hvk9w20wvipn-gllvm-2018-02-09-bin
```
