From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cue2pops: init at git-2018-01-04
Date: Wed, 21 Feb 2018 10:07:54 +0000
Message-ID: <35145.c367274972@nixpkgs.nixlore.dev>
In-Reply-To: <35145@nixpkgs.nixlore.dev>
References: <35145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35145#issuecomment-367274972
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35145&attempt_id=a8d841ed-9d94-4cdf-a047-73776a3ff05f)

Partial log (click to expand)
```
    ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pvgsqsb2zvsi3p2pw418kf743lg7a999-cue2pops-git-2018-01-04
shrinking /nix/store/pvgsqsb2zvsi3p2pw418kf743lg7a999-cue2pops-git-2018-01-04/bin/cue2pops
strip is /nix/store/adidfx4pa7vmvby0gjqqmiwg2x49yr27-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/pvgsqsb2zvsi3p2pw418kf743lg7a999-cue2pops-git-2018-01-04/bin 
patching script interpreter paths in /nix/store/pvgsqsb2zvsi3p2pw418kf743lg7a999-cue2pops-git-2018-01-04
checking for references to /tmp/nix-build-cue2pops-git-2018-01-04.drv-0 in /nix/store/pvgsqsb2zvsi3p2pw418kf743lg7a999-cue2pops-git-2018-01-04...
/nix/store/pvgsqsb2zvsi3p2pw418kf743lg7a999-cue2pops-git-2018-01-04
```
