From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-lfs: 2.4.2 -> 2.5.2
Date: Mon, 17 Sep 2018 20:27:00 +0000
Message-ID: <46799.c422158702@nixpkgs.nixlore.dev>
In-Reply-To: <46799@nixpkgs.nixlore.dev>
References: <46799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46799#issuecomment-422158702
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46799&attempt_id=f2531c4d-3017-4457-8c25-87d9aac9a323)

Attempted: git-lfs

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9lhp3ciwdy8h8fwmb4blvvd5jg614cay-git-lfs-2.5.2-bin
shrinking /nix/store/9lhp3ciwdy8h8fwmb4blvvd5jg614cay-git-lfs-2.5.2-bin/bin/git-lfs
shrinking /nix/store/9lhp3ciwdy8h8fwmb4blvvd5jg614cay-git-lfs-2.5.2-bin/bin/git-lfs-test-server-api
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9lhp3ciwdy8h8fwmb4blvvd5jg614cay-git-lfs-2.5.2-bin/bin
patching script interpreter paths in /nix/store/9lhp3ciwdy8h8fwmb4blvvd5jg614cay-git-lfs-2.5.2-bin
checking for references to /build in /nix/store/9lhp3ciwdy8h8fwmb4blvvd5jg614cay-git-lfs-2.5.2-bin...
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
/nix/store/9lhp3ciwdy8h8fwmb4blvvd5jg614cay-git-lfs-2.5.2-bin
```
