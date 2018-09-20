From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smtube: 18.3.0 -> 18.9.0
Date: Thu, 20 Sep 2018 11:25:59 +0000
Message-ID: <46960.c423148413@nixpkgs.nixlore.dev>
In-Reply-To: <46960@nixpkgs.nixlore.dev>
References: <46960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46960#issuecomment-423148413
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46960&attempt_id=1bbe1ff6-7bda-4b5d-82ad-b5d662bfd6e0)

Attempted: smtube

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/j8y6lbimippsdlikzi8ga4xkpddhznqb-smtube-18.9.0
shrinking /nix/store/j8y6lbimippsdlikzi8ga4xkpddhznqb-smtube-18.9.0/bin/smtube
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/j8y6lbimippsdlikzi8ga4xkpddhznqb-smtube-18.9.0/bin
patching script interpreter paths in /nix/store/j8y6lbimippsdlikzi8ga4xkpddhznqb-smtube-18.9.0
checking for references to /build in /nix/store/j8y6lbimippsdlikzi8ga4xkpddhznqb-smtube-18.9.0...
postPatchMkspecs
postPatchMkspecs
/nix/store/j8y6lbimippsdlikzi8ga4xkpddhznqb-smtube-18.9.0
```
