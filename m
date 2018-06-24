From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-user-guide: 1.20.0 -> 1.20.1
Date: Sun, 24 Jun 2018 03:42:47 +0000
Message-ID: <42480.c399726681@nixpkgs.nixlore.dev>
In-Reply-To: <42480@nixpkgs.nixlore.dev>
References: <42480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42480#issuecomment-399726681
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42480&attempt_id=b369b9f5-306b-41f8-9e40-f499105a80f5)

Attempted: mate.mate-user-guide

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-exec-am'.
 /nix/store/n7qp8pffvcb5ff52l2nrc3g2wvxfrk75-coreutils-8.29/bin/mkdir -p '/nix/store/0lv44nhic10r7ig8q4xy439b1byzv8ya-mate-user-guide-1.20.1/share/applications'
 /nix/store/n7qp8pffvcb5ff52l2nrc3g2wvxfrk75-coreutils-8.29/bin/install -c -m 644 mate-user-guide.desktop '/nix/store/0lv44nhic10r7ig8q4xy439b1byzv8ya-mate-user-guide-1.20.1/share/applications'
make[2]: Leaving directory '/build/mate-user-guide-1.20.1'
make[1]: Leaving directory '/build/mate-user-guide-1.20.1'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0lv44nhic10r7ig8q4xy439b1byzv8ya-mate-user-guide-1.20.1
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/0lv44nhic10r7ig8q4xy439b1byzv8ya-mate-user-guide-1.20.1
checking for references to /build in /nix/store/0lv44nhic10r7ig8q4xy439b1byzv8ya-mate-user-guide-1.20.1...
```
