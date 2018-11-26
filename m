From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubicorn: init at 4c7f3623
Date: Mon, 26 Nov 2018 18:35:09 +0000
Message-ID: <49194.c441748131@nixpkgs.nixlore.dev>
In-Reply-To: <49194@nixpkgs.nixlore.dev>
References: <49194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49194#issuecomment-441748131
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49194&attempt_id=c3a8ddae-f6bc-43ed-a21d-0cc105d5bac7)

Attempted: kubicorn

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ils0b5igziq675dv2am1pypwa17bwys0-kubicorn-2018-10-13-4c7f362-bin
shrinking /nix/store/ils0b5igziq675dv2am1pypwa17bwys0-kubicorn-2018-10-13-4c7f362-bin/bin/kubicorn
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ils0b5igziq675dv2am1pypwa17bwys0-kubicorn-2018-10-13-4c7f362-bin/bin
patching script interpreter paths in /nix/store/ils0b5igziq675dv2am1pypwa17bwys0-kubicorn-2018-10-13-4c7f362-bin
checking for references to /build in /nix/store/ils0b5igziq675dv2am1pypwa17bwys0-kubicorn-2018-10-13-4c7f362-bin...
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
/nix/store/ils0b5igziq675dv2am1pypwa17bwys0-kubicorn-2018-10-13-4c7f362-bin
```
