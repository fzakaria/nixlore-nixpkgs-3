From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.stgit: 0.18 -> 0.19
Date: Sun, 18 Nov 2018 06:23:13 +0000
Message-ID: <50541.c439670968@nixpkgs.nixlore.dev>
In-Reply-To: <50541@nixpkgs.nixlore.dev>
References: <50541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50541#issuecomment-439670968
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50541&attempt_id=e47dfd94-a704-4650-b755-90d3e9588240)

Attempted: gitAndTools.stgit

Partial log (click to expand)
```
creating /nix/store/kjrkhzyl40j2j228w9qp8b06h38jv48r-stgit-0.19/share/stgit/contrib
copying contrib/stgbashprompt.sh -> /nix/store/kjrkhzyl40j2j228w9qp8b06h38jv48r-stgit-0.19/share/stgit/contrib
creating /nix/store/kjrkhzyl40j2j228w9qp8b06h38jv48r-stgit-0.19/share/stgit/completion
copying stgit-completion.bash -> /nix/store/kjrkhzyl40j2j228w9qp8b06h38jv48r-stgit-0.19/share/stgit/completion
running install_egg_info
Writing /nix/store/kjrkhzyl40j2j228w9qp8b06h38jv48r-stgit-0.19/lib/python2.7/site-packages/stgit-0.19-py2.7.egg-info
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/kjrkhzyl40j2j228w9qp8b06h38jv48r-stgit-0.19/lib  /nix/store/kjrkhzyl40j2j228w9qp8b06h38jv48r-stgit-0.19/bin
patching script interpreter paths in /nix/store/kjrkhzyl40j2j228w9qp8b06h38jv48r-stgit-0.19
```
