From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackett: 0.8.716 -> 0.8.823
Date: Sat, 31 Mar 2018 14:06:39 +0000
Message-ID: <38223.c377695460@nixpkgs.nixlore.dev>
In-Reply-To: <38223@nixpkgs.nixlore.dev>
References: <38223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38223#issuecomment-377695460
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38223&attempt_id=5b89187d-726a-467b-878b-3d0d5bc7c2f6)

Attempted: jackett

Partial log (click to expand)
```
installing
post-installation fixup
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/p4740bqgbnxgm6nn0xfhjadrxf67jpi1-jackett-0.8.823/bin
patching script interpreter paths in /nix/store/p4740bqgbnxgm6nn0xfhjadrxf67jpi1-jackett-0.8.823
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/p4740bqgbnxgm6nn0xfhjadrxf67jpi1-jackett-0.8.823/share/jackett-0.8.823/install_service_macos: interpreter directive changed from "/bin/bash" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/bash"
/nix/store/p4740bqgbnxgm6nn0xfhjadrxf67jpi1-jackett-0.8.823
```
