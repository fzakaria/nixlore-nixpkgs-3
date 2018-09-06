From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pmd: 6.5.0 -> 6.7.0
Date: Thu, 06 Sep 2018 21:56:14 +0000
Message-ID: <46213.c419254215@nixpkgs.nixlore.dev>
In-Reply-To: <46213@nixpkgs.nixlore.dev>
References: <46213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46213#issuecomment-419254215
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46213&attempt_id=0ea46601-2030-49c9-80ba-072890184df4)

Attempted: pmd

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6aslmn49p6mjbfs8k537zryljh31y74h-pmd-6.7.0
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6aslmn49p6mjbfs8k537zryljh31y74h-pmd-6.7.0/lib  /nix/store/6aslmn49p6mjbfs8k537zryljh31y74h-pmd-6.7.0/bin
patching script interpreter paths in /nix/store/6aslmn49p6mjbfs8k537zryljh31y74h-pmd-6.7.0
/nix/store/6aslmn49p6mjbfs8k537zryljh31y74h-pmd-6.7.0/bin/run.sh: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/6aslmn49p6mjbfs8k537zryljh31y74h-pmd-6.7.0...
/nix/store/6aslmn49p6mjbfs8k537zryljh31y74h-pmd-6.7.0
```
