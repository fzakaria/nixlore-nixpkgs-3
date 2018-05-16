From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook 0.1.5 -> 0.1.7
Date: Wed, 16 May 2018 13:11:45 +0000
Message-ID: <40580.c389513052@nixpkgs.nixlore.dev>
In-Reply-To: <40580@nixpkgs.nixlore.dev>
References: <40580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40580#issuecomment-389513052
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40580&attempt_id=2ad9d699-ac52-4079-abcd-c81293ec140f)

Attempted: mdbook

Partial log (click to expand)
```
cp: -r not specified; omitting directory 'target/release/native'
cp: -r not specified; omitting directory 'target/release/examples'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ljr1w20m27wqspvxm0plpjdm98w4iq3k-mdbook-0.1.7
shrinking /nix/store/ljr1w20m27wqspvxm0plpjdm98w4iq3k-mdbook-0.1.7/bin/mdbook
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ljr1w20m27wqspvxm0plpjdm98w4iq3k-mdbook-0.1.7/bin
patching script interpreter paths in /nix/store/ljr1w20m27wqspvxm0plpjdm98w4iq3k-mdbook-0.1.7
checking for references to /build in /nix/store/ljr1w20m27wqspvxm0plpjdm98w4iq3k-mdbook-0.1.7...
/nix/store/ljr1w20m27wqspvxm0plpjdm98w4iq3k-mdbook-0.1.7
```
