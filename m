From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xidlehook: 0.4.8 -> 0.4.9
Date: Mon, 25 Jun 2018 19:11:08 +0000
Message-ID: <42573.c400063258@nixpkgs.nixlore.dev>
In-Reply-To: <42573@nixpkgs.nixlore.dev>
References: <42573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42573#issuecomment-400063258
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42573&attempt_id=931c2631-dd39-4e7c-8d30-f4c39fff5029)

Attempted: xidlehook

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/slv52p0c2rd2x31zik203d7fmb5hp3k5-xidlehook-0.4.9
shrinking /nix/store/slv52p0c2rd2x31zik203d7fmb5hp3k5-xidlehook-0.4.9/bin/xidlehook
shrinking RPATHs of ELF executables and libraries in /nix/store/slv52p0c2rd2x31zik203d7fmb5hp3k5-xidlehook-0.4.9
shrinking /nix/store/slv52p0c2rd2x31zik203d7fmb5hp3k5-xidlehook-0.4.9/bin/xidlehook
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/slv52p0c2rd2x31zik203d7fmb5hp3k5-xidlehook-0.4.9/bin
patching script interpreter paths in /nix/store/slv52p0c2rd2x31zik203d7fmb5hp3k5-xidlehook-0.4.9
checking for references to /build in /nix/store/slv52p0c2rd2x31zik203d7fmb5hp3k5-xidlehook-0.4.9...
/nix/store/slv52p0c2rd2x31zik203d7fmb5hp3k5-xidlehook-0.4.9
```
