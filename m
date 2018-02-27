From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fricas: 1.3.1 -> 1.3.2
Date: Tue, 27 Feb 2018 03:37:07 +0000
Message-ID: <35713.c368736637@nixpkgs.nixlore.dev>
In-Reply-To: <35713@nixpkgs.nixlore.dev>
References: <35713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35713#issuecomment-368736637
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35713&attempt_id=79594d35-e77d-4e2a-b698-7e562ee2061b)

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/a5jd56151vfblxz9qnx1mni3qm7m0vhg-fricas-1.3.2
/nix/store/a5jd56151vfblxz9qnx1mni3qm7m0vhg-fricas-1.3.2/bin/efricas: interpreter directive changed from "/bin/sh -" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh -"
/nix/store/a5jd56151vfblxz9qnx1mni3qm7m0vhg-fricas-1.3.2/bin/fricas: interpreter directive changed from "/bin/sh -" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh -"
/nix/store/a5jd56151vfblxz9qnx1mni3qm7m0vhg-fricas-1.3.2/lib/fricas/target/aarch64-unknown-linux-gnu/bin/fricas: interpreter directive changed from "/bin/sh -" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh -"
basename: invalid option -- 'f'
Try 'basename --help' for more information.
/nix/store/a5jd56151vfblxz9qnx1mni3qm7m0vhg-fricas-1.3.2/lib/fricas/target/aarch64-unknown-linux-gnu/lib/htsearch: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/a5jd56151vfblxz9qnx1mni3qm7m0vhg-fricas-1.3.2/lib/fricas/target/aarch64-unknown-linux-gnu/lib/SPADEDIT: interpreter directive changed from " /bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/a5jd56151vfblxz9qnx1mni3qm7m0vhg-fricas-1.3.2...
/nix/store/a5jd56151vfblxz9qnx1mni3qm7m0vhg-fricas-1.3.2
```
