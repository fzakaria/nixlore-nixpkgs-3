From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gecode_3: use bash to run "configure", fix error
Date: Thu, 01 Mar 2018 16:00:57 +0000
Message-ID: <36171.c369638773@nixpkgs.nixlore.dev>
In-Reply-To: <36171@nixpkgs.nixlore.dev>
References: <36171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36171#issuecomment-369638773
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36171&attempt_id=24e8b310-dc83-4772-ae63-2332babd7d5c)

Partial log (click to expand)
```
shrinking /nix/store/y5pfahhmbm8r8bjph7vqgslz05bjjx63-gecode-3.7.3/lib/libgecodeset.so.32.0
shrinking /nix/store/y5pfahhmbm8r8bjph7vqgslz05bjjx63-gecode-3.7.3/lib/libgecodeminimodel.so.32.0
shrinking /nix/store/y5pfahhmbm8r8bjph7vqgslz05bjjx63-gecode-3.7.3/lib/libgecodeflatzinc.so.32.0
shrinking /nix/store/y5pfahhmbm8r8bjph7vqgslz05bjjx63-gecode-3.7.3/lib/libgecodesupport.so.32.0
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/y5pfahhmbm8r8bjph7vqgslz05bjjx63-gecode-3.7.3/lib  /nix/store/y5pfahhmbm8r8bjph7vqgslz05bjjx63-gecode-3.7.3/bin 
patching script interpreter paths in /nix/store/y5pfahhmbm8r8bjph7vqgslz05bjjx63-gecode-3.7.3
/nix/store/y5pfahhmbm8r8bjph7vqgslz05bjjx63-gecode-3.7.3/bin/mzn-gecode: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-gecode-3.7.3.drv-0 in /nix/store/y5pfahhmbm8r8bjph7vqgslz05bjjx63-gecode-3.7.3...
/nix/store/y5pfahhmbm8r8bjph7vqgslz05bjjx63-gecode-3.7.3
```
