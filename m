From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] utillinux: 2.32 -> 2.32.1
Date: Tue, 17 Jul 2018 01:57:05 +0000
Message-ID: <43646.c405434623@nixpkgs.nixlore.dev>
In-Reply-To: <43646@nixpkgs.nixlore.dev>
References: <43646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43646#issuecomment-405434623
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43646&attempt_id=a1a56064-0848-44fc-a99c-418172889eb4)

Attempted: utillinux

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/nas6bx5hjawv9d0hd2dl7jzfhxxym9jh-util-linux-2.32.1/lib
patching script interpreter paths in /nix/store/nas6bx5hjawv9d0hd2dl7jzfhxxym9jh-util-linux-2.32.1
/nix/store/nas6bx5hjawv9d0hd2dl7jzfhxxym9jh-util-linux-2.32.1/share/doc/util-linux/getopt/getopt-parse.bash: interpreter directive changed from "/bin/bash" to "/nix/store/xlv8nwq2cbxm2yancb3yk3424ziyb91q-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/nas6bx5hjawv9d0hd2dl7jzfhxxym9jh-util-linux-2.32.1...
shrinking RPATHs of ELF executables and libraries in /nix/store/557wfyjjmrw3xnm9afka3wlcwvs43p3f-util-linux-2.32.1-man
gzipping man pages under /nix/store/557wfyjjmrw3xnm9afka3wlcwvs43p3f-util-linux-2.32.1-man/share/man/
strip is /nix/store/h0nc84ybvb8g724fwysvcghh1675wjli-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/557wfyjjmrw3xnm9afka3wlcwvs43p3f-util-linux-2.32.1-man
checking for references to /build in /nix/store/557wfyjjmrw3xnm9afka3wlcwvs43p3f-util-linux-2.32.1-man...
/nix/store/jabmmcr7xbxmkyndz021sds96bxss67c-util-linux-2.32.1-bin
```
