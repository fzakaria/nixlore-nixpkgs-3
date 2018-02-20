From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] multimc: 0.5.1 -> 0.6.1
Date: Tue, 20 Feb 2018 15:04:14 +0000
Message-ID: <35221.c367005748@nixpkgs.nixlore.dev>
In-Reply-To: <35221@nixpkgs.nixlore.dev>
References: <35221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35221#issuecomment-367005748
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35221&attempt_id=8be56c3a-119b-4d7c-a106-f97f182dc497)

Partial log (click to expand)
```
shrinking /nix/store/zdy39fw6vzcql57279brzk3fw2msr210-multimc-0.6.1/bin/.MultiMC-wrapped
shrinking /nix/store/zdy39fw6vzcql57279brzk3fw2msr210-multimc-0.6.1/bin/libMultiMC_gui.so
shrinking /nix/store/zdy39fw6vzcql57279brzk3fw2msr210-multimc-0.6.1/bin/libMultiMC_unpack200.so
strip is /nix/store/adidfx4pa7vmvby0gjqqmiwg2x49yr27-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/zdy39fw6vzcql57279brzk3fw2msr210-multimc-0.6.1/bin 
patching script interpreter paths in /nix/store/zdy39fw6vzcql57279brzk3fw2msr210-multimc-0.6.1
/nix/store/zdy39fw6vzcql57279brzk3fw2msr210-multimc-0.6.1/MultiMC: interpreter directive changed from "/bin/bash" to "/nix/store/fcxliihmhm2ak9z4890gk0qw63zsbrcx-bash-4.4-p12/bin/bash"
checking for references to /tmp/nix-build-multimc-0.6.1.drv-0 in /nix/store/zdy39fw6vzcql57279brzk3fw2msr210-multimc-0.6.1...
postPatchMkspecs
/nix/store/zdy39fw6vzcql57279brzk3fw2msr210-multimc-0.6.1
```
