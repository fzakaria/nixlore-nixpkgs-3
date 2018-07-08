From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.sip: 4.19.6 -> 4.19.8
Date: Sun, 08 Jul 2018 22:41:47 +0000
Message-ID: <42917.c403322938@nixpkgs.nixlore.dev>
In-Reply-To: <42917@nixpkgs.nixlore.dev>
References: <42917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42917#issuecomment-403322938
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42917&attempt_id=9efdfa1e-163f-4b06-add2-206a870a22fb)

Attempted: python27Packages.sip, python36Packages.sip

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/g1s0mfj3vvnrib3w4sjscp86agigq267-python3.6-sip-4.19.8
shrinking /nix/store/g1s0mfj3vvnrib3w4sjscp86agigq267-python3.6-sip-4.19.8/lib/python3.6/site-packages/sip.so
shrinking /nix/store/g1s0mfj3vvnrib3w4sjscp86agigq267-python3.6-sip-4.19.8/bin/sip
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/g1s0mfj3vvnrib3w4sjscp86agigq267-python3.6-sip-4.19.8/lib  /nix/store/g1s0mfj3vvnrib3w4sjscp86agigq267-python3.6-sip-4.19.8/bin
patching script interpreter paths in /nix/store/g1s0mfj3vvnrib3w4sjscp86agigq267-python3.6-sip-4.19.8
checking for references to /build in /nix/store/g1s0mfj3vvnrib3w4sjscp86agigq267-python3.6-sip-4.19.8...
/nix/store/xny6hz5x1ywv8c2hca8xm5d5gp1xwxpn-python2.7-sip-4.19.8
/nix/store/g1s0mfj3vvnrib3w4sjscp86agigq267-python3.6-sip-4.19.8
```
