From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Isso: init at 0.10.6 (plus dependencies)
Date: Tue, 17 Apr 2018 02:30:58 +0000
Message-ID: <34296.c381811568@nixpkgs.nixlore.dev>
In-Reply-To: <34296@nixpkgs.nixlore.dev>
References: <34296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34296#issuecomment-381811568
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34296&attempt_id=12e58d37-588f-4909-b837-d1322cd01f3b)

Attempted: python2.pkgs.misaka, python3.pkgs.misaka

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lpagqxkh49y835a1hi7ci7yhjdjl4sqj-python3.6-misaka-2.1.0
shrinking /nix/store/lpagqxkh49y835a1hi7ci7yhjdjl4sqj-python3.6-misaka-2.1.0/lib/python3.6/site-packages/misaka/_hoedown.abi3.so
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lpagqxkh49y835a1hi7ci7yhjdjl4sqj-python3.6-misaka-2.1.0/lib  /nix/store/lpagqxkh49y835a1hi7ci7yhjdjl4sqj-python3.6-misaka-2.1.0/bin
patching script interpreter paths in /nix/store/lpagqxkh49y835a1hi7ci7yhjdjl4sqj-python3.6-misaka-2.1.0
checking for references to /build in /nix/store/lpagqxkh49y835a1hi7ci7yhjdjl4sqj-python3.6-misaka-2.1.0...
wrapping `/nix/store/lpagqxkh49y835a1hi7ci7yhjdjl4sqj-python3.6-misaka-2.1.0/bin/misaka'...
/nix/store/wgnda2v2v7jicg7sb29i4nj3q711p8qj-python2.7-misaka-2.1.0
/nix/store/lpagqxkh49y835a1hi7ci7yhjdjl4sqj-python3.6-misaka-2.1.0
```
