From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eprover: fix build in non-GCC environments
Date: Wed, 14 Feb 2018 22:55:23 +0000
Message-ID: <34986.c365772574@nixpkgs.nixlore.dev>
In-Reply-To: <34986@nixpkgs.nixlore.dev>
References: <34986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34986#issuecomment-365772574
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34986&attempt_id=75866aa4-cd34-4910-a9df-1c77a72c302e)

Partial log (click to expand)
```
sh -c 'development_tools/e_install DOC/man/ekb_ginsert.1  /nix/store/w51rnlxvg3zrynrcr3znm5w7zkvs1x0b-eprover-2.0/share/man'
sh -c 'development_tools/e_install DOC/man/ekb_insert.1   /nix/store/w51rnlxvg3zrynrcr3znm5w7zkvs1x0b-eprover-2.0/share/man'
post-installation fixup
gzipping man pages under /nix/store/w51rnlxvg3zrynrcr3znm5w7zkvs1x0b-eprover-2.0/share/man/
strip is /nix/store/5a88zk3jgimdmzg8rfhvm93kxib3njf9-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/w51rnlxvg3zrynrcr3znm5w7zkvs1x0b-eprover-2.0/bin
patching script interpreter paths in /nix/store/w51rnlxvg3zrynrcr3znm5w7zkvs1x0b-eprover-2.0
/nix/store/w51rnlxvg3zrynrcr3znm5w7zkvs1x0b-eprover-2.0/bin/eproof: interpreter directive changed from "/bin/bash -f" to "/nix/store/s8mff1kmnc63b21ybdid2ni0fw7mzy7r-bash-4.4-p12/bin/bash -f"
/nix/store/w51rnlxvg3zrynrcr3znm5w7zkvs1x0b-eprover-2.0/bin/eproof_ram: interpreter directive changed from "/bin/bash -f" to "/nix/store/s8mff1kmnc63b21ybdid2ni0fw7mzy7r-bash-4.4-p12/bin/bash -f"
/nix/store/w51rnlxvg3zrynrcr3znm5w7zkvs1x0b-eprover-2.0
```
