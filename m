From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bat: init at 0.2.0
Date: Tue, 01 May 2018 16:11:33 +0000
Message-ID: <39748.c385711373@nixpkgs.nixlore.dev>
In-Reply-To: <39748@nixpkgs.nixlore.dev>
References: <39748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39748#issuecomment-385711373
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39748&attempt_id=821c5e38-7e03-479b-b632-d007d87c1496)

Attempted: bat

Partial log (click to expand)
```
cp: -r not specified; omitting directory 'target/release/native'
cp: -r not specified; omitting directory 'target/release/deps'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/v0zaqxf0j2kjd7liwkahkbplawifwns4-bat-0.2.0
shrinking /nix/store/v0zaqxf0j2kjd7liwkahkbplawifwns4-bat-0.2.0/bin/bat
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/v0zaqxf0j2kjd7liwkahkbplawifwns4-bat-0.2.0/bin
patching script interpreter paths in /nix/store/v0zaqxf0j2kjd7liwkahkbplawifwns4-bat-0.2.0
checking for references to /build in /nix/store/v0zaqxf0j2kjd7liwkahkbplawifwns4-bat-0.2.0...
/nix/store/v0zaqxf0j2kjd7liwkahkbplawifwns4-bat-0.2.0
```
