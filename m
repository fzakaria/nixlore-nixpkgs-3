From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3: add C++ compiler support for distutils
Date: Thu, 26 Apr 2018 22:29:21 +0000
Message-ID: <39576.c384808435@nixpkgs.nixlore.dev>
In-Reply-To: <39576@nixpkgs.nixlore.dev>
References: <39576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39576#issuecomment-384808435
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39576&attempt_id=56f3d260-ea9a-42a3-9777-c62c0fb8f701)

Attempted: python3

Partial log (click to expand)
```
strip is /nix/store/jfnxjmhyjin5h5mz8w26g9mq0x8gy5kg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5yh2c6al9258dxi4m80c0q2b15ak1xdx-python3-3.6.5/lib  /nix/store/5yh2c6al9258dxi4m80c0q2b15ak1xdx-python3-3.6.5/bin
patching script interpreter paths in /nix/store/5yh2c6al9258dxi4m80c0q2b15ak1xdx-python3-3.6.5
/nix/store/5yh2c6al9258dxi4m80c0q2b15ak1xdx-python3-3.6.5/bin/python3.6m-config: interpreter directive changed from "/bin/sh" to "/nix/store/522ligjgrfhf2yfvy9xq7l1s788mwpwz-bash-4.4-p19/bin/sh"
/nix/store/5yh2c6al9258dxi4m80c0q2b15ak1xdx-python3-3.6.5/lib/python3.6/ctypes/macholib/fetch_macholib: interpreter directive changed from "/bin/sh" to "/nix/store/522ligjgrfhf2yfvy9xq7l1s788mwpwz-bash-4.4-p19/bin/sh"
/nix/store/5yh2c6al9258dxi4m80c0q2b15ak1xdx-python3-3.6.5/lib/python3.6/config-3.6m-x86_64-linux-gnu/makesetup: interpreter directive changed from " /bin/sh" to "/nix/store/522ligjgrfhf2yfvy9xq7l1s788mwpwz-bash-4.4-p19/bin/sh"
/nix/store/5yh2c6al9258dxi4m80c0q2b15ak1xdx-python3-3.6.5/lib/python3.6/config-3.6m-x86_64-linux-gnu/install-sh: interpreter directive changed from "/bin/sh" to "/nix/store/522ligjgrfhf2yfvy9xq7l1s788mwpwz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/5yh2c6al9258dxi4m80c0q2b15ak1xdx-python3-3.6.5...
wrong ELF type
/nix/store/5yh2c6al9258dxi4m80c0q2b15ak1xdx-python3-3.6.5
```
