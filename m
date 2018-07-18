From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwup: 1.2.1 -> 1.2.3
Date: Wed, 18 Jul 2018 23:05:51 +0000
Message-ID: <43777.c406101229@nixpkgs.nixlore.dev>
In-Reply-To: <43777@nixpkgs.nixlore.dev>
References: <43777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43777#issuecomment-406101229
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43777&attempt_id=2b854c66-df53-4046-a384-6135b7dab205)

Attempted: fwup

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4g4acp9iig60w08fmyq052wpx7jj62i2-fwup-1.2.3
shrinking /nix/store/4g4acp9iig60w08fmyq052wpx7jj62i2-fwup-1.2.3/bin/fwup
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4g4acp9iig60w08fmyq052wpx7jj62i2-fwup-1.2.3/bin
patching script interpreter paths in /nix/store/4g4acp9iig60w08fmyq052wpx7jj62i2-fwup-1.2.3
/nix/store/4g4acp9iig60w08fmyq052wpx7jj62i2-fwup-1.2.3/bin/img2fwup: interpreter directive changed from "/bin/bash" to "/nix/store/z9qg7lpkrajdnlgw5pxp9yx984prl1fi-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/4g4acp9iig60w08fmyq052wpx7jj62i2-fwup-1.2.3...
/nix/store/4g4acp9iig60w08fmyq052wpx7jj62i2-fwup-1.2.3
```
