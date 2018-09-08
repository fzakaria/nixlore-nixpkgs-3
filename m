From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sks,nixos/sks: Various minor improvements
Date: Sat, 08 Sep 2018 15:23:04 +0000
Message-ID: <46370.c419650778@nixpkgs.nixlore.dev>
In-Reply-To: <46370@nixpkgs.nixlore.dev>
References: <46370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46370#issuecomment-419650778
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46370&attempt_id=218be1d0-91f2-4ed5-b6e8-1782b5ef6acc)

Attempted: sks

Partial log (click to expand)
```
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/v4dxj2xl6zl608pbaa8d3anyvkk0x1lb-sks-1.1.6/bin
patching script interpreter paths in /nix/store/v4dxj2xl6zl608pbaa8d3anyvkk0x1lb-sks-1.1.6
/nix/store/v4dxj2xl6zl608pbaa8d3anyvkk0x1lb-sks-1.1.6/bin/sks_build.sh: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/v4dxj2xl6zl608pbaa8d3anyvkk0x1lb-sks-1.1.6...
shrinking RPATHs of ELF executables and libraries in /nix/store/lkv05nlndr1dd5mn02hsz851kvlv8yrn-sks-1.1.6-webSamples
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/lkv05nlndr1dd5mn02hsz851kvlv8yrn-sks-1.1.6-webSamples
checking for references to /build in /nix/store/lkv05nlndr1dd5mn02hsz851kvlv8yrn-sks-1.1.6-webSamples...
/nix/store/v4dxj2xl6zl608pbaa8d3anyvkk0x1lb-sks-1.1.6
```
