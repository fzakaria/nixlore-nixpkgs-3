From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Firefox on Darwin
Date: Wed, 01 Aug 2018 02:02:26 +0000
Message-ID: <44186.c409424373@nixpkgs.nixlore.dev>
In-Reply-To: <44186@nixpkgs.nixlore.dev>
References: <44186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44186#issuecomment-409424373
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44186&attempt_id=a3f4dae7-f147-4f0c-86ff-a9b8a66f77b1)

Attempted: darwin.objc4, libuv, xcbuild

Partial log (click to expand)
```
building '/nix/store/6har1nhh1zsmh03f16qbaya20jqk2k4m-xcode-select.drv'...
building '/nix/store/1cg68mng3b0571qvhd53jjzdb1rphb5j-Platforms.drv'...
building '/nix/store/gdiryq8xa8dycfp7pbm4202xqwwwbn9h-xcrun.drv'...
copying path '/nix/store/rq1mmq43172c2mbx3k62rh0k73605vyr-clang-wrapper-5.0.2' from 'https://cache.nixos.org'...
building '/nix/store/jjawvh8n38914hq2ldzwpqb903qv3cql-Toolchains.drv'...
building '/nix/store/fim00f86db9wqhwvy9sdg012h6rmn9dn-xcodebuild-0.1.2-pre.drv'...
patching script interpreter paths in /nix/store/i1w4mkfpnzc3k85ppvzm1c7ij3f3kfib-xcodebuild-0.1.2-pre
/nix/store/946a6sffinz3gqdachx9s8q0zr98cxj8-objc4-osx-10.11.6
/nix/store/77fr454yin5kncd81pvmygig304a6qyv-libuv-1.21.0
/nix/store/i1w4mkfpnzc3k85ppvzm1c7ij3f3kfib-xcodebuild-0.1.2-pre
```
