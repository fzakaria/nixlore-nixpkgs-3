From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snabb: 2016.04 -> 2018.01.2
Date: Sun, 18 Mar 2018 01:02:05 +0000
Message-ID: <37262.c373964620@nixpkgs.nixlore.dev>
In-Reply-To: <37262@nixpkgs.nixlore.dev>
References: <37262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37262#issuecomment-373964620
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37262&attempt_id=c998490a-5e52-4ce9-8ddc-00240c4b3be7)

Attempted: snabb

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source/src'
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/l7sm6qf2hgj6qmw5kfyc35r4879inllf-snabb-2018.01.2
shrinking /nix/store/l7sm6qf2hgj6qmw5kfyc35r4879inllf-snabb-2018.01.2/bin/snabb
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/l7sm6qf2hgj6qmw5kfyc35r4879inllf-snabb-2018.01.2/bin
patching script interpreter paths in /nix/store/l7sm6qf2hgj6qmw5kfyc35r4879inllf-snabb-2018.01.2
checking for references to /build in /nix/store/l7sm6qf2hgj6qmw5kfyc35r4879inllf-snabb-2018.01.2...
/nix/store/l7sm6qf2hgj6qmw5kfyc35r4879inllf-snabb-2018.01.2
```
