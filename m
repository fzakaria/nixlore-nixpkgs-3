From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uefitool: init at 0.25.1
Date: Mon, 03 Sep 2018 23:03:20 +0000
Message-ID: <45963.c418203251@nixpkgs.nixlore.dev>
In-Reply-To: <45963@nixpkgs.nixlore.dev>
References: <45963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45963#issuecomment-418203251
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45963&attempt_id=ed9921cb-5623-4701-b3cc-92af5a22b598)

Attempted: uefitool

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/9s8s41w4q0p29z35hd8s47qvcvp2szfm-UEFITool-0.25.1
shrinking /nix/store/9s8s41w4q0p29z35hd8s47qvcvp2szfm-UEFITool-0.25.1/bin/UEFITool
shrinking /nix/store/9s8s41w4q0p29z35hd8s47qvcvp2szfm-UEFITool-0.25.1/bin/UEFIReplace
shrinking /nix/store/9s8s41w4q0p29z35hd8s47qvcvp2szfm-UEFITool-0.25.1/bin/UEFIPatch
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9s8s41w4q0p29z35hd8s47qvcvp2szfm-UEFITool-0.25.1/bin
patching script interpreter paths in /nix/store/9s8s41w4q0p29z35hd8s47qvcvp2szfm-UEFITool-0.25.1
checking for references to /build in /nix/store/9s8s41w4q0p29z35hd8s47qvcvp2szfm-UEFITool-0.25.1...
postPatchMkspecs
/nix/store/9s8s41w4q0p29z35hd8s47qvcvp2szfm-UEFITool-0.25.1
```
