From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discover: init at 5.15.3
Date: Mon, 21 May 2018 07:07:58 +0000
Message-ID: <34756.c390571706@nixpkgs.nixlore.dev>
In-Reply-To: <34756@nixpkgs.nixlore.dev>
References: <34756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34756#issuecomment-390571706
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34756&attempt_id=99b6efcf-5318-497d-85dc-f1fbb3ba6755)

Attempted: appstream-qt, discover

Partial log (click to expand)
```
shrinking /nix/store/66156rqryrrbdzpgr6s9vs0cpvk7xzby-discover-5.12.5/lib/qt-5.10/plugins/discover/packagekit-backend.so
shrinking /nix/store/66156rqryrrbdzpgr6s9vs0cpvk7xzby-discover-5.12.5/lib/qt-5.10/plugins/discover/kns-backend.so
shrinking /nix/store/66156rqryrrbdzpgr6s9vs0cpvk7xzby-discover-5.12.5/lib/plasma-discover/libDiscoverNotifiers.so
shrinking /nix/store/66156rqryrrbdzpgr6s9vs0cpvk7xzby-discover-5.12.5/lib/plasma-discover/libDiscoverCommon.so
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/66156rqryrrbdzpgr6s9vs0cpvk7xzby-discover-5.12.5/lib  /nix/store/66156rqryrrbdzpgr6s9vs0cpvk7xzby-discover-5.12.5/bin
patching script interpreter paths in /nix/store/66156rqryrrbdzpgr6s9vs0cpvk7xzby-discover-5.12.5
checking for references to /build in /nix/store/66156rqryrrbdzpgr6s9vs0cpvk7xzby-discover-5.12.5...
postPatchMkspecs
postPatchMkspecs
```
