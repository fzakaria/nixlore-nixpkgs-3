From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nauty: 26r10 -> 26r11
Date: Wed, 03 Oct 2018 13:07:56 +0000
Message-ID: <47754.c426630801@nixpkgs.nixlore.dev>
In-Reply-To: <47754@nixpkgs.nixlore.dev>
References: <47754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47754#issuecomment-426630801
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47754&attempt_id=38749c27-9869-4c46-9175-61205cddffc1)

Attempted: nauty

Partial log (click to expand)
```
shrinking /nix/store/v61k8qjcnbg5z1m10scj57c7bm8rqny6-nauty-26r11/bin/twohamg
shrinking /nix/store/v61k8qjcnbg5z1m10scj57c7bm8rqny6-nauty-26r11/bin/dretodot
shrinking /nix/store/v61k8qjcnbg5z1m10scj57c7bm8rqny6-nauty-26r11/bin/copyg
shrinking /nix/store/v61k8qjcnbg5z1m10scj57c7bm8rqny6-nauty-26r11/bin/hamheuristic
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/v61k8qjcnbg5z1m10scj57c7bm8rqny6-nauty-26r11/bin
patching script interpreter paths in /nix/store/v61k8qjcnbg5z1m10scj57c7bm8rqny6-nauty-26r11
/nix/store/v61k8qjcnbg5z1m10scj57c7bm8rqny6-nauty-26r11/bin/configure: interpreter directive changed from " /bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/v61k8qjcnbg5z1m10scj57c7bm8rqny6-nauty-26r11...
/nix/store/v61k8qjcnbg5z1m10scj57c7bm8rqny6-nauty-26r11
```
