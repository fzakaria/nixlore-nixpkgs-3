From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: 7.6p1 -> 7.7p1
Date: Wed, 23 May 2018 09:44:34 +0000
Message-ID: <40967.c391287640@nixpkgs.nixlore.dev>
In-Reply-To: <40967@nixpkgs.nixlore.dev>
References: <40967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40967#issuecomment-391287640
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40967&attempt_id=4911c731-7bd0-4a84-996c-7fe351d75a3b)

Attempted: openssh

Partial log (click to expand)
```
shrinking /nix/store/awbjkvrcswprby1c9470ga4g0155s8gn-openssh-7.7p1/bin/ssh-add
shrinking /nix/store/awbjkvrcswprby1c9470ga4g0155s8gn-openssh-7.7p1/bin/scp
shrinking /nix/store/awbjkvrcswprby1c9470ga4g0155s8gn-openssh-7.7p1/bin/ssh
gzipping man pages under /nix/store/awbjkvrcswprby1c9470ga4g0155s8gn-openssh-7.7p1/share/man/
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/awbjkvrcswprby1c9470ga4g0155s8gn-openssh-7.7p1/libexec  /nix/store/awbjkvrcswprby1c9470ga4g0155s8gn-openssh-7.7p1/bin
patching script interpreter paths in /nix/store/awbjkvrcswprby1c9470ga4g0155s8gn-openssh-7.7p1
/nix/store/awbjkvrcswprby1c9470ga4g0155s8gn-openssh-7.7p1/bin/ssh-copy-id: interpreter directive changed from "/bin/sh" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/awbjkvrcswprby1c9470ga4g0155s8gn-openssh-7.7p1...
/nix/store/awbjkvrcswprby1c9470ga4g0155s8gn-openssh-7.7p1
```
