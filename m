From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvm6: 6.0.0 -> 6.0.1 (18.03 edition)
Date: Sat, 30 Jun 2018 18:34:31 +0000
Message-ID: <42825.c401558603@nixpkgs.nixlore.dev>
In-Reply-To: <42825@nixpkgs.nixlore.dev>
References: <42825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42825#issuecomment-401558603
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42825&attempt_id=40797b60-b044-4aa8-be49-8818587f4bc7)

Attempted: llvm_6

Partial log (click to expand)
```
/nix/store/0y7i19y84imkcp98b4dxlcmvri72j5pb-llvm-6.0.1-python/share/opt-viewer/opt-stats.py: interpreter directive changed from "/usr/bin/env python2.7" to "/nix/store/2k0ap4hvl25rxlwhhva9ydhcsx8z3p0k-python-2.7.15/bin/python2.7"
/nix/store/0y7i19y84imkcp98b4dxlcmvri72j5pb-llvm-6.0.1-python/share/opt-viewer/opt-viewer.py: interpreter directive changed from "/usr/bin/env python2.7" to "/nix/store/2k0ap4hvl25rxlwhhva9ydhcsx8z3p0k-python-2.7.15/bin/python2.7"
/nix/store/0y7i19y84imkcp98b4dxlcmvri72j5pb-llvm-6.0.1-python/share/opt-viewer/optrecord.py: interpreter directive changed from "/usr/bin/env python2.7" to "/nix/store/2k0ap4hvl25rxlwhhva9ydhcsx8z3p0k-python-2.7.15/bin/python2.7"
checking for references to /build in /nix/store/0y7i19y84imkcp98b4dxlcmvri72j5pb-llvm-6.0.1-python...
shrinking RPATHs of ELF executables and libraries in /nix/store/949cwdicqnhhdwcyqwg2iw2k8fljcxwz-llvm-6.0.1-lib
shrinking /nix/store/949cwdicqnhhdwcyqwg2iw2k8fljcxwz-llvm-6.0.1-lib/lib/libLLVM-6.0.so
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/949cwdicqnhhdwcyqwg2iw2k8fljcxwz-llvm-6.0.1-lib/lib
patching script interpreter paths in /nix/store/949cwdicqnhhdwcyqwg2iw2k8fljcxwz-llvm-6.0.1-lib
checking for references to /build in /nix/store/949cwdicqnhhdwcyqwg2iw2k8fljcxwz-llvm-6.0.1-lib...
```
