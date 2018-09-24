From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doitlive: 3.0.3 -> 4.0.1
Date: Mon, 24 Sep 2018 11:14:12 +0000
Message-ID: <46668.c423941367@nixpkgs.nixlore.dev>
In-Reply-To: <46668@nixpkgs.nixlore.dev>
References: <46668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46668#issuecomment-423941367
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46668&attempt_id=68dd3fff-26af-4d7e-bc58-63815850dd3e)

Attempted: doitlive, python27Packages.click-didyoumean, python27Packages.shellingham, python36Packages.click-completion, python36Packages.click-didyoumean, python36Packages.shellingham

The following builds were skipped because they don't evaluate on aarch64-linux: python27Packages.click-completion

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/i8xy774s80dfy9y1ilcj4yx87dyaxlpr-doitlive-4.0.1/lib  /nix/store/i8xy774s80dfy9y1ilcj4yx87dyaxlpr-doitlive-4.0.1/bin
patching script interpreter paths in /nix/store/i8xy774s80dfy9y1ilcj4yx87dyaxlpr-doitlive-4.0.1
checking for references to /build in /nix/store/i8xy774s80dfy9y1ilcj4yx87dyaxlpr-doitlive-4.0.1...
wrapping `/nix/store/i8xy774s80dfy9y1ilcj4yx87dyaxlpr-doitlive-4.0.1/bin/doitlive'...
/nix/store/i8xy774s80dfy9y1ilcj4yx87dyaxlpr-doitlive-4.0.1
/nix/store/7rbgp4hifcvw3cl2x5lsf8fvjgxn1608-python2.7-click-didyoumean-0.0.3
/nix/store/z9ln9bm3zkclwwv0q1x1h1cd3ymrzf6x-python2.7-shellingham-1.2.6
/nix/store/jvkqqm4ya26hyy0ij9kk83xzgwf757ba-python3.6-click-completion-0.4.1
/nix/store/y1jyndxpjcciaxzbjdrvma0bwavjm60v-python3.6-click-didyoumean-0.0.3
/nix/store/00dq3vf1sd8my068vrd4vs8yf4y4ckrs-python3.6-shellingham-1.2.6
```
