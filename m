From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libphonenumber: init at 8.9.9
Date: Thu, 12 Jul 2018 05:30:24 +0000
Message-ID: <43397.c404394023@nixpkgs.nixlore.dev>
In-Reply-To: <43397@nixpkgs.nixlore.dev>
References: <43397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43397#issuecomment-404394023
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43397&attempt_id=17cad46b-0dfc-4c25-bd88-baf5640769b5)

Attempted: phonenumber

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/yghg2xxgs6qz87wg0b6cgwd8jmdam3v7-phonenumber-8.9.9
shrinking /nix/store/yghg2xxgs6qz87wg0b6cgwd8jmdam3v7-phonenumber-8.9.9/lib64/libphonenumber.so.8.9
shrinking /nix/store/yghg2xxgs6qz87wg0b6cgwd8jmdam3v7-phonenumber-8.9.9/lib64/libgeocoding.so.8.9
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yghg2xxgs6qz87wg0b6cgwd8jmdam3v7-phonenumber-8.9.9/lib64
patching script interpreter paths in /nix/store/yghg2xxgs6qz87wg0b6cgwd8jmdam3v7-phonenumber-8.9.9
checking for references to /build in /nix/store/yghg2xxgs6qz87wg0b6cgwd8jmdam3v7-phonenumber-8.9.9...
moving /nix/store/yghg2xxgs6qz87wg0b6cgwd8jmdam3v7-phonenumber-8.9.9/lib64/* to /nix/store/yghg2xxgs6qz87wg0b6cgwd8jmdam3v7-phonenumber-8.9.9/lib
/nix/store/yghg2xxgs6qz87wg0b6cgwd8jmdam3v7-phonenumber-8.9.9
```
