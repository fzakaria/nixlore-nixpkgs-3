From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba: 4.7.6 -> 4.7.9
Date: Wed, 15 Aug 2018 22:41:01 +0000
Message-ID: <45091.c413361771@nixpkgs.nixlore.dev>
In-Reply-To: <45091@nixpkgs.nixlore.dev>
References: <45091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45091#issuecomment-413361771
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45091&attempt_id=ba526f19-a879-4074-86de-3a15669fad85)

Attempted: samba

Partial log (click to expand)
```
strip is /nix/store/hy39vplmzpwckvzxgyhr54dwz0mnfv2p-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/656vxgzazgjw1b6k3jkgc1k3aqhxijmj-samba-4.7.9-dev/lib
patching script interpreter paths in /nix/store/656vxgzazgjw1b6k3jkgc1k3aqhxijmj-samba-4.7.9-dev
checking for references to /build in /nix/store/656vxgzazgjw1b6k3jkgc1k3aqhxijmj-samba-4.7.9-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/9zn6a498638hdadx55wnjlqn8y4j3276-samba-4.7.9-man
gzipping man pages under /nix/store/9zn6a498638hdadx55wnjlqn8y4j3276-samba-4.7.9-man/share/man/
strip is /nix/store/hy39vplmzpwckvzxgyhr54dwz0mnfv2p-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/9zn6a498638hdadx55wnjlqn8y4j3276-samba-4.7.9-man
checking for references to /build in /nix/store/9zn6a498638hdadx55wnjlqn8y4j3276-samba-4.7.9-man...
/nix/store/cr2f07vhj7ky543m093ii849ghxazss6-samba-4.7.9
```
