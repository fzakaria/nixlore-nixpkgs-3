From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] BAP update to 1.4
Date: Thu, 01 Mar 2018 23:53:03 +0000
Message-ID: <36194.c369772438@nixpkgs.nixlore.dev>
In-Reply-To: <36194@nixpkgs.nixlore.dev>
References: <36194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36194#issuecomment-369772438
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36194&attempt_id=f23fcd70-335a-4b93-997c-514c0a5af96a)

Partial log (click to expand)
```
install flags: install SHELL=/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash
install -m644 _build/bap/libbap.so /nix/store/8153pdy3cym5412nv73p70j22yma2fjr-libbap-master-2018-03-01/lib/
install -m644 _build/bap/generated/bap.h /nix/store/8153pdy3cym5412nv73p70j22yma2fjr-libbap-master-2018-03-01/include/
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/8153pdy3cym5412nv73p70j22yma2fjr-libbap-master-2018-03-01/lib
patching script interpreter paths in /nix/store/8153pdy3cym5412nv73p70j22yma2fjr-libbap-master-2018-03-01
/nix/store/ij4z3jda3yz19ms1bknx2hsy4y0pvk6y-ocaml-bap-1.4.0
/nix/store/0jb4vbw8ciihsd295l0ajaii5ddbbqpj-python2.7-bap-1.3.1
/nix/store/8153pdy3cym5412nv73p70j22yma2fjr-libbap-master-2018-03-01
```
