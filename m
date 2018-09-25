From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aravis: init at 0.5.13
Date: Tue, 25 Sep 2018 04:13:36 +0000
Message-ID: <45274.c424201725@nixpkgs.nixlore.dev>
In-Reply-To: <45274@nixpkgs.nixlore.dev>
References: <45274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45274#issuecomment-424201725
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45274&attempt_id=498fcc73-f4e5-4daf-bcaa-1faf3c3d8b03)

Attempted: aravis

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/z9mwhk0li02b1kwzra8lsazk314gmv69-aravis-0.5.13
checking for references to /build in /nix/store/z9mwhk0li02b1kwzra8lsazk314gmv69-aravis-0.5.13...
shrinking RPATHs of ELF executables and libraries in /nix/store/x1ri7y7hsafxcd7jjdm6bc4v2z399zlm-aravis-0.5.13-lib
shrinking /nix/store/x1ri7y7hsafxcd7jjdm6bc4v2z399zlm-aravis-0.5.13-lib/lib/gstreamer-1.0/libgstaravis-0.6.so
shrinking /nix/store/x1ri7y7hsafxcd7jjdm6bc4v2z399zlm-aravis-0.5.13-lib/lib/libaravis-0.6.so.0.0.0
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/x1ri7y7hsafxcd7jjdm6bc4v2z399zlm-aravis-0.5.13-lib/lib
patching script interpreter paths in /nix/store/x1ri7y7hsafxcd7jjdm6bc4v2z399zlm-aravis-0.5.13-lib
checking for references to /build in /nix/store/x1ri7y7hsafxcd7jjdm6bc4v2z399zlm-aravis-0.5.13-lib...
/nix/store/k8h1a01vi497620fwb8v550489h4wiws-aravis-0.5.13-bin
```
