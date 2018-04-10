From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smtube: 18.1.0 -> 18.3.0
Date: Tue, 10 Apr 2018 20:25:05 +0000
Message-ID: <38700.c380234949@nixpkgs.nixlore.dev>
In-Reply-To: <38700@nixpkgs.nixlore.dev>
References: <38700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38700#issuecomment-380234949
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38700&attempt_id=bc1d775f-efb5-4d15-a1ca-839c7c744dad)

Attempted: smtube

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/samlqqmdzqcfz0a31vfxhg4vhsj79f19-smtube-18.3.0
shrinking /nix/store/samlqqmdzqcfz0a31vfxhg4vhsj79f19-smtube-18.3.0/bin/smtube
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/samlqqmdzqcfz0a31vfxhg4vhsj79f19-smtube-18.3.0/bin
patching script interpreter paths in /nix/store/samlqqmdzqcfz0a31vfxhg4vhsj79f19-smtube-18.3.0
checking for references to /build in /nix/store/samlqqmdzqcfz0a31vfxhg4vhsj79f19-smtube-18.3.0...
postPatchMkspecs
postPatchMkspecs
/nix/store/samlqqmdzqcfz0a31vfxhg4vhsj79f19-smtube-18.3.0
```
