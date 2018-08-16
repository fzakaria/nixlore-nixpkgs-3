From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.tig: 2.4.0 -> 2.4.1
Date: Thu, 16 Aug 2018 19:30:03 +0000
Message-ID: <45137.c413658762@nixpkgs.nixlore.dev>
In-Reply-To: <45137@nixpkgs.nixlore.dev>
References: <45137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45137#issuecomment-413658762
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45137&attempt_id=08020ebf-a530-4a5f-95c9-7fce85d78c2c)

Attempted: gitAndTools.tig

Partial log (click to expand)
```
rm doc/tigmanual.7.xml doc/tig.1.xml doc/tigrc.5.xml
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wf4c72hzdgp3bw71445ah6vwbrc409nf-tig-2.4.1
shrinking /nix/store/wf4c72hzdgp3bw71445ah6vwbrc409nf-tig-2.4.1/bin/.tig-wrapped
gzipping man pages under /nix/store/wf4c72hzdgp3bw71445ah6vwbrc409nf-tig-2.4.1/share/man/
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wf4c72hzdgp3bw71445ah6vwbrc409nf-tig-2.4.1/bin
patching script interpreter paths in /nix/store/wf4c72hzdgp3bw71445ah6vwbrc409nf-tig-2.4.1
checking for references to /build in /nix/store/wf4c72hzdgp3bw71445ah6vwbrc409nf-tig-2.4.1...
/nix/store/wf4c72hzdgp3bw71445ah6vwbrc409nf-tig-2.4.1
```
