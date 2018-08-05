From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appimagekit: init at 20180727
Date: Sun, 05 Aug 2018 20:40:19 +0000
Message-ID: <44520.c410546427@nixpkgs.nixlore.dev>
In-Reply-To: <44520@nixpkgs.nixlore.dev>
References: <44520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44520#issuecomment-410546427
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44520&attempt_id=56becf72-9635-458d-a88c-260bc9a39e9a)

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
