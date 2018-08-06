From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appimagekit: init at 20180727
Date: Mon, 06 Aug 2018 10:57:59 +0000
Message-ID: <44520.c410670692@nixpkgs.nixlore.dev>
In-Reply-To: <44520@nixpkgs.nixlore.dev>
References: <44520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44520#issuecomment-410670692
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44520&attempt_id=4759c9bf-1453-4337-a6db-a2ce876ea1f4)

Attempted: appimagekit

Partial log (click to expand)
```
shrinking /nix/store/m9hl0m1da28bhpj2g3dp7xar8dhcbmx2-appimagekit-20180727/bin/digest
shrinking /nix/store/m9hl0m1da28bhpj2g3dp7xar8dhcbmx2-appimagekit-20180727/bin/appimagetool
shrinking /nix/store/m9hl0m1da28bhpj2g3dp7xar8dhcbmx2-appimagekit-20180727/bin/AppRun
shrinking /nix/store/m9hl0m1da28bhpj2g3dp7xar8dhcbmx2-appimagekit-20180727/lib/libappimage.so
shrinking /nix/store/m9hl0m1da28bhpj2g3dp7xar8dhcbmx2-appimagekit-20180727/lib/appimagekit/runtime
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/m9hl0m1da28bhpj2g3dp7xar8dhcbmx2-appimagekit-20180727/lib  /nix/store/m9hl0m1da28bhpj2g3dp7xar8dhcbmx2-appimagekit-20180727/bin
patching script interpreter paths in /nix/store/m9hl0m1da28bhpj2g3dp7xar8dhcbmx2-appimagekit-20180727
checking for references to /build in /nix/store/m9hl0m1da28bhpj2g3dp7xar8dhcbmx2-appimagekit-20180727...
/nix/store/m9hl0m1da28bhpj2g3dp7xar8dhcbmx2-appimagekit-20180727
```
