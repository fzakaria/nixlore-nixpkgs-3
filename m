From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloud-init: reduce closure size
Date: Fri, 20 Apr 2018 14:37:12 +0000
Message-ID: <39254.c383116852@nixpkgs.nixlore.dev>
In-Reply-To: <39254@nixpkgs.nixlore.dev>
References: <39254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39254#issuecomment-383116852
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39254&attempt_id=1849ca98-5908-452f-b352-1effd013efe1)

Attempted: cloud-init

Partial log (click to expand)
```
Successfully installed cloud-init-0.7.9
/build/cloud-init-0.7.9
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hasbr2d1234bgkp37r306f6g0gmijd2j-cloud-init-0.7.9
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hasbr2d1234bgkp37r306f6g0gmijd2j-cloud-init-0.7.9/lib  /nix/store/hasbr2d1234bgkp37r306f6g0gmijd2j-cloud-init-0.7.9/bin
patching script interpreter paths in /nix/store/hasbr2d1234bgkp37r306f6g0gmijd2j-cloud-init-0.7.9
/nix/store/hasbr2d1234bgkp37r306f6g0gmijd2j-cloud-init-0.7.9/lib/python2.7/site-packages/nix/store/hasbr2d1234bgkp37r306f6g0gmijd2j-cloud-init-0.7.9/lib/systemd/system-generators/cloud-init-generator: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/hasbr2d1234bgkp37r306f6g0gmijd2j-cloud-init-0.7.9...
wrapping `/nix/store/hasbr2d1234bgkp37r306f6g0gmijd2j-cloud-init-0.7.9/bin/cloud-init'...
```
