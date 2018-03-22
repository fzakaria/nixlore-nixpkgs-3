From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnumake3: remove
Date: Thu, 22 Mar 2018 21:38:16 +0000
Message-ID: <37658.c375466172@nixpkgs.nixlore.dev>
In-Reply-To: <37658@nixpkgs.nixlore.dev>
References: <37658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37658#issuecomment-375466172
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37658&attempt_id=a34ac6cb-b326-40fa-af42-39bb72ffc27e)

Attempted: coq2html, coq_8_3, lensfun, ngrep

Partial log (click to expand)
```
gzipping man pages under /nix/store/ghv2p4lx1xq9hdmbmdxycv9ckbl57bkd-coq-8.3pl4/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ghv2p4lx1xq9hdmbmdxycv9ckbl57bkd-coq-8.3pl4/lib  /nix/store/ghv2p4lx1xq9hdmbmdxycv9ckbl57bkd-coq-8.3pl4/bin
patching script interpreter paths in /nix/store/ghv2p4lx1xq9hdmbmdxycv9ckbl57bkd-coq-8.3pl4
checking for references to /build in /nix/store/ghv2p4lx1xq9hdmbmdxycv9ckbl57bkd-coq-8.3pl4...
wrong ELF type
/nix/store/mjwwg22x24sg02f44gly9xfclb8llk0v-coq2html-20170720
/nix/store/ghv2p4lx1xq9hdmbmdxycv9ckbl57bkd-coq-8.3pl4
/nix/store/l9m5p9gkai4205l0sgix2fyq68sf8sdi-lensfun-0.3.2
/nix/store/a0w6ik8f9lj6hj9zi66lzilzcqc8kgvx-ngrep-1.47
```
