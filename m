From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetchFromGitHub: add goPackagePath similar to meta.homepage
Date: Thu, 01 Nov 2018 17:46:39 +0000
Message-ID: <49595.c435124990@nixpkgs.nixlore.dev>
In-Reply-To: <49595@nixpkgs.nixlore.dev>
References: <49595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49595#issuecomment-435124990
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49595&attempt_id=f9fe4d09-4bbf-4cd3-9594-bae3b3ab63d3)

Attempted: circleci-cli, gh-ost, saml2aws, wuzz

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lprawkx7am2bfy1pianipcrbysdk5vh7-saml2aws-2.6.1-bin
shrinking /nix/store/lprawkx7am2bfy1pianipcrbysdk5vh7-saml2aws-2.6.1-bin/bin/saml2aws
strip is /nix/store/qjrnv0qw44bw1hc23zhfh26xd1c25dfs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lprawkx7am2bfy1pianipcrbysdk5vh7-saml2aws-2.6.1-bin/bin
patching script interpreter paths in /nix/store/lprawkx7am2bfy1pianipcrbysdk5vh7-saml2aws-2.6.1-bin
checking for references to /build in /nix/store/lprawkx7am2bfy1pianipcrbysdk5vh7-saml2aws-2.6.1-bin...
strip is /nix/store/qjrnv0qw44bw1hc23zhfh26xd1c25dfs-binutils-2.30/bin/strip
error: build of '/nix/store/y7yjj5sk57m28i29iyy49lcbj6h5qjhl-gh-ost-1.0.36.drv' failed
```
