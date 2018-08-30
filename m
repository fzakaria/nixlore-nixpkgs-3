From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] itk: 4.13.0 -> 4.13.1
Date: Thu, 30 Aug 2018 23:46:54 +0000
Message-ID: <45827.c417503478@nixpkgs.nixlore.dev>
In-Reply-To: <45827@nixpkgs.nixlore.dev>
References: <45827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45827#issuecomment-417503478
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45827&attempt_id=aefeef8b-9f29-405f-9560-e1e6ea19507c)

Attempted: itk

Partial log (click to expand)
```
shrinking /nix/store/gzd18pkzkrmwqkhyx75y3m74skviiv3x-itk-4.13.1/lib/libitkv3p_netlib-4.13.so.1
shrinking /nix/store/gzd18pkzkrmwqkhyx75y3m74skviiv3x-itk-4.13.1/lib/libitknetlib-4.13.so.1
shrinking /nix/store/gzd18pkzkrmwqkhyx75y3m74skviiv3x-itk-4.13.1/lib/libitkvcl-4.13.so.1
shrinking /nix/store/gzd18pkzkrmwqkhyx75y3m74skviiv3x-itk-4.13.1/lib/libitksys-4.13.so.1
shrinking /nix/store/gzd18pkzkrmwqkhyx75y3m74skviiv3x-itk-4.13.1/lib/libitkdouble-conversion-4.13.so.1
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gzd18pkzkrmwqkhyx75y3m74skviiv3x-itk-4.13.1/lib  /nix/store/gzd18pkzkrmwqkhyx75y3m74skviiv3x-itk-4.13.1/bin
patching script interpreter paths in /nix/store/gzd18pkzkrmwqkhyx75y3m74skviiv3x-itk-4.13.1
head: write error: Broken pipe
checking for references to /build in /nix/store/gzd18pkzkrmwqkhyx75y3m74skviiv3x-itk-4.13.1...
```
