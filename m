From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwup: 1.1.0 -> 1.2.1
Date: Tue, 19 Jun 2018 21:09:58 +0000
Message-ID: <42274.c398546929@nixpkgs.nixlore.dev>
In-Reply-To: <42274@nixpkgs.nixlore.dev>
References: <42274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42274#issuecomment-398546929
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42274&attempt_id=afadc1c1-d013-4433-a43c-208b5357aa13)

Attempted: fwup

Partial log (click to expand)
```
 /nix/store/phl4rr4zq1ydz4v3h4r1pkwnk81gq3ss-coreutils-8.29/bin/install -c img2fwup '/nix/store/2vmsc70fz2rl51wir3cg3w3q26ww9zby-fwup-1.2.1/bin'
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-fwup-1.2.1.drv-0/source'
make[1]: Leaving directory '/private/tmp/nix-build-fwup-1.2.1.drv-0/source'
post-installation fixup
strip is /nix/store/8q05v40n0f7amgw70pk6bkb23r7hrzgn-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/2vmsc70fz2rl51wir3cg3w3q26ww9zby-fwup-1.2.1/bin
patching script interpreter paths in /nix/store/2vmsc70fz2rl51wir3cg3w3q26ww9zby-fwup-1.2.1
/nix/store/2vmsc70fz2rl51wir3cg3w3q26ww9zby-fwup-1.2.1/bin/img2fwup: interpreter directive changed from "/bin/bash" to "/nix/store/7jlpy03vrh1v74b6rnrclbqc9s40ixkg-bash-4.4-p19/bin/bash"
/nix/store/2vmsc70fz2rl51wir3cg3w3q26ww9zby-fwup-1.2.1
```
