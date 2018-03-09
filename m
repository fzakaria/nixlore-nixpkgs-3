From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librime: 1.2.9 -> 1.2.10
Date: Fri, 09 Mar 2018 07:08:38 +0000
Message-ID: <36610.c371731807@nixpkgs.nixlore.dev>
In-Reply-To: <36610@nixpkgs.nixlore.dev>
References: <36610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36610#issuecomment-371731807
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36610&attempt_id=875f5ebb-d267-4868-bff6-9485a03cbf07)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/i14qrs2nf387q4b0pcxw0jdn2fjvd2nd-librime-1.2.10
shrinking /nix/store/i14qrs2nf387q4b0pcxw0jdn2fjvd2nd-librime-1.2.10/bin/rime_dict_manager
shrinking /nix/store/i14qrs2nf387q4b0pcxw0jdn2fjvd2nd-librime-1.2.10/bin/rime_deployer
shrinking /nix/store/i14qrs2nf387q4b0pcxw0jdn2fjvd2nd-librime-1.2.10/lib/librime.so.1.2.10
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/i14qrs2nf387q4b0pcxw0jdn2fjvd2nd-librime-1.2.10/lib  /nix/store/i14qrs2nf387q4b0pcxw0jdn2fjvd2nd-librime-1.2.10/bin 
patching script interpreter paths in /nix/store/i14qrs2nf387q4b0pcxw0jdn2fjvd2nd-librime-1.2.10
checking for references to /tmp/nix-build-librime-1.2.10.drv-0 in /nix/store/i14qrs2nf387q4b0pcxw0jdn2fjvd2nd-librime-1.2.10...
/nix/store/i14qrs2nf387q4b0pcxw0jdn2fjvd2nd-librime-1.2.10
```
