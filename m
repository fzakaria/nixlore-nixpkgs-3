From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmux: 2.7 -> 2.8
Date: Tue, 16 Oct 2018 17:11:14 +0000
Message-ID: <48574.c430319349@nixpkgs.nixlore.dev>
In-Reply-To: <48574@nixpkgs.nixlore.dev>
References: <48574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48574#issuecomment-430319349
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48574&attempt_id=0cc90422-9bab-4550-b64b-5380d70a912b)

Attempted: tmux

Partial log (click to expand)
```
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pq5an6ahnrd6z3dwk3cdwpv611wk5gy3-tmux-2.8/bin
patching script interpreter paths in /nix/store/pq5an6ahnrd6z3dwk3cdwpv611wk5gy3-tmux-2.8
checking for references to /build in /nix/store/pq5an6ahnrd6z3dwk3cdwpv611wk5gy3-tmux-2.8...
shrinking RPATHs of ELF executables and libraries in /nix/store/cplhwgpfkmb9w7jgnaircmmzy7wrr1q6-tmux-2.8-man
gzipping man pages under /nix/store/cplhwgpfkmb9w7jgnaircmmzy7wrr1q6-tmux-2.8-man/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/cplhwgpfkmb9w7jgnaircmmzy7wrr1q6-tmux-2.8-man
checking for references to /build in /nix/store/cplhwgpfkmb9w7jgnaircmmzy7wrr1q6-tmux-2.8-man...
/nix/store/pq5an6ahnrd6z3dwk3cdwpv611wk5gy3-tmux-2.8
```
