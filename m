From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mopidy-iris: 3.17.5 -> 3.18.0
Date: Fri, 11 May 2018 11:21:26 +0000
Message-ID: <40336.c388336315@nixpkgs.nixlore.dev>
In-Reply-To: <40336@nixpkgs.nixlore.dev>
References: <40336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40336#issuecomment-388336315
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40336&attempt_id=5feadeb0-746f-4b07-b17c-80bfa312046c)

Attempted: mopidy-iris

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/y271db2sfd8w4xh73sc0ligbbswpvhp8-Mopidy-Iris-3.18.0
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/y271db2sfd8w4xh73sc0ligbbswpvhp8-Mopidy-Iris-3.18.0/lib
patching script interpreter paths in /nix/store/y271db2sfd8w4xh73sc0ligbbswpvhp8-Mopidy-Iris-3.18.0
head: error writing 'standard output': Broken pipe
head: error writing 'standard output': Broken pipe
head: error writing 'standard output': Broken pipe
/nix/store/y271db2sfd8w4xh73sc0ligbbswpvhp8-Mopidy-Iris-3.18.0/lib/python2.7/site-packages/mopidy_iris/system.sh: interpreter directive changed from "/bin/bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/y271db2sfd8w4xh73sc0ligbbswpvhp8-Mopidy-Iris-3.18.0...
/nix/store/y271db2sfd8w4xh73sc0ligbbswpvhp8-Mopidy-Iris-3.18.0
```
