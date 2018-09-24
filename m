From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update ycmd for go 1.11
Date: Mon, 24 Sep 2018 06:33:51 +0000
Message-ID: <47254.c423886319@nixpkgs.nixlore.dev>
In-Reply-To: <47254@nixpkgs.nixlore.dev>
References: <47254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47254#issuecomment-423886319
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47254&attempt_id=417fcbf5-a657-44f9-b9e3-27168a564e3d)

Attempted: ycmd

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/5n1b4qc86980wnvin6dkrvy9khqrj65l-ycmd-2018-09-20/lib  /nix/store/5n1b4qc86980wnvin6dkrvy9khqrj65l-ycmd-2018-09-20/bin
patching script interpreter paths in /nix/store/5n1b4qc86980wnvin6dkrvy9khqrj65l-ycmd-2018-09-20
/nix/store/5n1b4qc86980wnvin6dkrvy9khqrj65l-ycmd-2018-09-20/lib/ycmd/third_party/python-future/check_rst.sh: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/5n1b4qc86980wnvin6dkrvy9khqrj65l-ycmd-2018-09-20/lib/ycmd/third_party/bottle/docs/_locale/update.sh: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/5n1b4qc86980wnvin6dkrvy9khqrj65l-ycmd-2018-09-20/lib/ycmd/third_party/bottle/test/travis_setup.sh: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/5n1b4qc86980wnvin6dkrvy9khqrj65l-ycmd-2018-09-20/lib/ycmd/third_party/parso/deploy-master.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/5n1b4qc86980wnvin6dkrvy9khqrj65l-ycmd-2018-09-20/lib/ycmd/third_party/jedi/travis_install.sh: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/5n1b4qc86980wnvin6dkrvy9khqrj65l-ycmd-2018-09-20/lib/ycmd/third_party/jedi/deploy-master.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/5n1b4qc86980wnvin6dkrvy9khqrj65l-ycmd-2018-09-20...
/nix/store/5n1b4qc86980wnvin6dkrvy9khqrj65l-ycmd-2018-09-20
```
