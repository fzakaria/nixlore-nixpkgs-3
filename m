From: "freeman42x" <freeman42x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_stack_on_ghc821.ghcWithPackages_is_broken_-_Setup.hs:7:31:_?= =?utf-8?q?error_Module_=E2=80=98Distribution.Package=E2=80=99_does_not_ex?= =?utf-8?q?port_=E2=80=98PackageName(PackageName)=E2=80=99?=
Date: Mon, 30 Oct 2017 19:43:32 +0000
Message-ID: <30998.c340561545@nixpkgs.nixlore.dev>
In-Reply-To: <30998@nixpkgs.nixlore.dev>
References: <30998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30998#issuecomment-340561545
X-GitHub-Login: freeman42x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This builds it fine:

    nix-shell -p "haskell.packages.ghc802.ghcWithPackages (pkgs: [pkgs.stack])"
