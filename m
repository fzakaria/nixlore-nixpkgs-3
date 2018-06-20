From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.RcppEigen: fix Darwin build
Date: Wed, 20 Jun 2018 17:46:32 +0000
Message-ID: <42289.c398837914@nixpkgs.nixlore.dev>
In-Reply-To: <42289@nixpkgs.nixlore.dev>
References: <42289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42289#issuecomment-398837914
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42289&attempt_id=20a3a181-e5fe-4504-9ef7-97cacd6e1c56)

Attempted: rPackages.RcppEigen

Partial log (click to expand)
```
** help
*** installing help indices
** building package indices
** installing vignettes
** testing if installed package can be loaded
* DONE (RcppEigen)
post-installation fixup
strip is /nix/store/8q05v40n0f7amgw70pk6bkb23r7hrzgn-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/dlj4kqy3akvypbadn8h4ksfxnxkqy573-r-RcppEigen-0.3.3.4.0
/nix/store/dlj4kqy3akvypbadn8h4ksfxnxkqy573-r-RcppEigen-0.3.3.4.0
```
