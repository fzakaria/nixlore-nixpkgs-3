From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-appraise: init unstable at 2018-02-26
Date: Tue, 18 Sep 2018 07:58:39 +0000
Message-ID: <46781.c422294114@nixpkgs.nixlore.dev>
In-Reply-To: <46781@nixpkgs.nixlore.dev>
References: <46781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46781#issuecomment-422294114
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46781&attempt_id=e1f81674-3721-491d-b222-141e81017849)

Attempted: gitAndTools.git-appraise

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/m63mr83fsdy9qp1v763v1c41yi6m2p9i-git-appraise-unstable-2018-02-26-bin
shrinking /nix/store/m63mr83fsdy9qp1v763v1c41yi6m2p9i-git-appraise-unstable-2018-02-26-bin/bin/git-appraise
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/m63mr83fsdy9qp1v763v1c41yi6m2p9i-git-appraise-unstable-2018-02-26-bin/bin
patching script interpreter paths in /nix/store/m63mr83fsdy9qp1v763v1c41yi6m2p9i-git-appraise-unstable-2018-02-26-bin
checking for references to /build in /nix/store/m63mr83fsdy9qp1v763v1c41yi6m2p9i-git-appraise-unstable-2018-02-26-bin...
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
/nix/store/m63mr83fsdy9qp1v763v1c41yi6m2p9i-git-appraise-unstable-2018-02-26-bin
```
