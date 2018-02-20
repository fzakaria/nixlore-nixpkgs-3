From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] multimc: 0.5.1 -> 0.6.1
Date: Tue, 20 Feb 2018 14:30:36 +0000
Message-ID: <35221.c366994576@nixpkgs.nixlore.dev>
In-Reply-To: <35221@nixpkgs.nixlore.dev>
References: <35221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35221#issuecomment-366994576
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35221&attempt_id=0ec92122-8ea2-4706-8362-b6238e9099bf)

Partial log (click to expand)
```
shrinking /nix/store/qcgsf2g4lnyq0xcf42y807kbrz25pmhg-multimc-0.6.1/bin/.MultiMC-wrapped
shrinking /nix/store/qcgsf2g4lnyq0xcf42y807kbrz25pmhg-multimc-0.6.1/bin/libMultiMC_gui.so
shrinking /nix/store/qcgsf2g4lnyq0xcf42y807kbrz25pmhg-multimc-0.6.1/bin/libMultiMC_unpack200.so
strip is /nix/store/adidfx4pa7vmvby0gjqqmiwg2x49yr27-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/qcgsf2g4lnyq0xcf42y807kbrz25pmhg-multimc-0.6.1/bin 
patching script interpreter paths in /nix/store/qcgsf2g4lnyq0xcf42y807kbrz25pmhg-multimc-0.6.1
/nix/store/qcgsf2g4lnyq0xcf42y807kbrz25pmhg-multimc-0.6.1/MultiMC: interpreter directive changed from "/bin/bash" to "/nix/store/fcxliihmhm2ak9z4890gk0qw63zsbrcx-bash-4.4-p12/bin/bash"
checking for references to /tmp/nix-build-multimc-0.6.1.drv-0 in /nix/store/qcgsf2g4lnyq0xcf42y807kbrz25pmhg-multimc-0.6.1...
postPatchMkspecs
/nix/store/qcgsf2g4lnyq0xcf42y807kbrz25pmhg-multimc-0.6.1
```
