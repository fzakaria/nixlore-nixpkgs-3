From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snapper: 0.7.2 -> 0.8.0
Date: Thu, 08 Nov 2018 18:44:10 +0000
Message-ID: <49929.c437111021@nixpkgs.nixlore.dev>
In-Reply-To: <49929@nixpkgs.nixlore.dev>
References: <49929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49929#issuecomment-437111021
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49929&attempt_id=b5239a9b-6d3c-4106-bd2d-3e2fecabc10e)

Attempted: snapper

Partial log (click to expand)
```
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6hss32mnk9sh19mm4glsgds2sjk9vpai-snapper-0.8.0/lib  /nix/store/6hss32mnk9sh19mm4glsgds2sjk9vpai-snapper-0.8.0/bin  /nix/store/6hss32mnk9sh19mm4glsgds2sjk9vpai-snapper-0.8.0/sbin
patching script interpreter paths in /nix/store/6hss32mnk9sh19mm4glsgds2sjk9vpai-snapper-0.8.0
/nix/store/6hss32mnk9sh19mm4glsgds2sjk9vpai-snapper-0.8.0/lib/pam_snapper/pam_snapper_userdel.sh: interpreter directive changed from "/bin/bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
/nix/store/6hss32mnk9sh19mm4glsgds2sjk9vpai-snapper-0.8.0/lib/pam_snapper/pam_snapper_useradd.sh: interpreter directive changed from "/bin/bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
/nix/store/6hss32mnk9sh19mm4glsgds2sjk9vpai-snapper-0.8.0/lib/pam_snapper/pam_snapper_pamconfig.sh: interpreter directive changed from "/bin/bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
/nix/store/6hss32mnk9sh19mm4glsgds2sjk9vpai-snapper-0.8.0/lib/pam_snapper/pam_snapper_homeconvert.sh: interpreter directive changed from "/bin/bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/6hss32mnk9sh19mm4glsgds2sjk9vpai-snapper-0.8.0...
moving /nix/store/6hss32mnk9sh19mm4glsgds2sjk9vpai-snapper-0.8.0/sbin/* to /nix/store/6hss32mnk9sh19mm4glsgds2sjk9vpai-snapper-0.8.0/bin
/nix/store/6hss32mnk9sh19mm4glsgds2sjk9vpai-snapper-0.8.0
```
