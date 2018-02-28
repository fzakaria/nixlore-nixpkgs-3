From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peco: 0.5.1 -> 0.5.2
Date: Wed, 28 Feb 2018 11:06:24 +0000
Message-ID: <35955.c369205910@nixpkgs.nixlore.dev>
In-Reply-To: <35955@nixpkgs.nixlore.dev>
References: <35955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35955#issuecomment-369205910
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35955&attempt_id=abe3cc9f-34de-4555-b9fa-3daa840c5953)

Partial log (click to expand)
```
strip is /nix/store/viv0il4zpdqj4p7yamwbmn2k9pb8dcnv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/7hncrjm35ngnawywr1lqlcgr3ma4w2k5-peco-0.5.2-bin/bin
patching script interpreter paths in /nix/store/7hncrjm35ngnawywr1lqlcgr3ma4w2k5-peco-0.5.2-bin
checking for references to /build in /nix/store/7hncrjm35ngnawywr1lqlcgr3ma4w2k5-peco-0.5.2-bin...
cannot find section .dynamic
shrinking RPATHs of ELF executables and libraries in /nix/store/3mp3hf9z2vbc6nr02scdlfgf0w6hyavg-peco-0.5.2
strip is /nix/store/viv0il4zpdqj4p7yamwbmn2k9pb8dcnv-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/3mp3hf9z2vbc6nr02scdlfgf0w6hyavg-peco-0.5.2
checking for references to /build in /nix/store/3mp3hf9z2vbc6nr02scdlfgf0w6hyavg-peco-0.5.2...
/nix/store/7hncrjm35ngnawywr1lqlcgr3ma4w2k5-peco-0.5.2-bin
```
