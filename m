From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git2r: add SSH support
Date: Wed, 12 Sep 2018 08:08:03 +0000
Message-ID: <46547.c420553373@nixpkgs.nixlore.dev>
In-Reply-To: <46547@nixpkgs.nixlore.dev>
References: <46547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46547#issuecomment-420553373
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46547&attempt_id=34a4e5c6-cfc5-4e2f-97e7-cd6a36287b50)

Attempted: rPackages.git2r

Partial log (click to expand)
```
** building package indices
** testing if installed package can be loaded
* DONE (git2r)
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7i8zi96y65v46cchi23vkvf6zsmz953i-r-git2r-0.21.0
shrinking /nix/store/7i8zi96y65v46cchi23vkvf6zsmz953i-r-git2r-0.21.0/library/git2r/libs/git2r.so
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/7i8zi96y65v46cchi23vkvf6zsmz953i-r-git2r-0.21.0
checking for references to /build in /nix/store/7i8zi96y65v46cchi23vkvf6zsmz953i-r-git2r-0.21.0...
/nix/store/7i8zi96y65v46cchi23vkvf6zsmz953i-r-git2r-0.21.0
```
