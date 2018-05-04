From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minitube: 2.4 -> 2.9
Date: Fri, 04 May 2018 16:00:22 +0000
Message-ID: <39977.c386646685@nixpkgs.nixlore.dev>
In-Reply-To: <39977@nixpkgs.nixlore.dev>
References: <39977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39977#issuecomment-386646685
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39977&attempt_id=c2f8c205-e25e-4132-a55f-ba2b3111c364)

Attempted: minitube

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/nvzbppw85rqff0i5h0p9cawbmjccxsr2-minitube-2.9
shrinking /nix/store/nvzbppw85rqff0i5h0p9cawbmjccxsr2-minitube-2.9/bin/.minitube-wrapped
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nvzbppw85rqff0i5h0p9cawbmjccxsr2-minitube-2.9/bin
patching script interpreter paths in /nix/store/nvzbppw85rqff0i5h0p9cawbmjccxsr2-minitube-2.9
checking for references to /build in /nix/store/nvzbppw85rqff0i5h0p9cawbmjccxsr2-minitube-2.9...
postPatchMkspecs
postPatchMkspecs
/nix/store/nvzbppw85rqff0i5h0p9cawbmjccxsr2-minitube-2.9
```
