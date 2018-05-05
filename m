From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cni-plugins: 0.7.0 -> 0.7.1
Date: Sat, 05 May 2018 05:13:13 +0000
Message-ID: <39784.c386780155@nixpkgs.nixlore.dev>
In-Reply-To: <39784@nixpkgs.nixlore.dev>
References: <39784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39784#issuecomment-386780155
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39784&attempt_id=da153848-6cde-4755-84f2-998eaf4f6e61)

Attempted: cni-plugins

Partial log (click to expand)
```
shrinking /nix/store/943gn9xwkrgwwhbdqvfj4a6qx91qav0f-cni-plugins-0.7.1/bin/bridge
shrinking /nix/store/943gn9xwkrgwwhbdqvfj4a6qx91qav0f-cni-plugins-0.7.1/bin/ipvlan
shrinking /nix/store/943gn9xwkrgwwhbdqvfj4a6qx91qav0f-cni-plugins-0.7.1/bin/tuning
shrinking /nix/store/943gn9xwkrgwwhbdqvfj4a6qx91qav0f-cni-plugins-0.7.1/bin/vlan
shrinking /nix/store/943gn9xwkrgwwhbdqvfj4a6qx91qav0f-cni-plugins-0.7.1/bin/portmap
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/943gn9xwkrgwwhbdqvfj4a6qx91qav0f-cni-plugins-0.7.1/bin
patching script interpreter paths in /nix/store/943gn9xwkrgwwhbdqvfj4a6qx91qav0f-cni-plugins-0.7.1
checking for references to /build in /nix/store/943gn9xwkrgwwhbdqvfj4a6qx91qav0f-cni-plugins-0.7.1...
/nix/store/943gn9xwkrgwwhbdqvfj4a6qx91qav0f-cni-plugins-0.7.1
```
