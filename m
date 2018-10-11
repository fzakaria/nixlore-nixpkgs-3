From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libSM: 1.2.2 -> 1.2.3
Date: Thu, 11 Oct 2018 17:15:26 +0000
Message-ID: <48174.c429041195@nixpkgs.nixlore.dev>
In-Reply-To: <48174@nixpkgs.nixlore.dev>
References: <48174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48174#issuecomment-429041195
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48174&attempt_id=4f76b76e-8e56-4806-9c2d-680920d42baf)

Attempted: xorg.libSM

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/d41s6n5cbm4zzp8ksiqjsbyi2agqxs2b-libSM-1.2.3-dev
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/d41s6n5cbm4zzp8ksiqjsbyi2agqxs2b-libSM-1.2.3-dev/lib
patching script interpreter paths in /nix/store/d41s6n5cbm4zzp8ksiqjsbyi2agqxs2b-libSM-1.2.3-dev
checking for references to /build in /nix/store/d41s6n5cbm4zzp8ksiqjsbyi2agqxs2b-libSM-1.2.3-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/rgw1xblzz6l22dgl3q19hinr4q36lzqi-libSM-1.2.3-doc
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/rgw1xblzz6l22dgl3q19hinr4q36lzqi-libSM-1.2.3-doc
checking for references to /build in /nix/store/rgw1xblzz6l22dgl3q19hinr4q36lzqi-libSM-1.2.3-doc...
/nix/store/02l0w1iyi9d6z8ik8y8md5b9v25ysxs2-libSM-1.2.3
```
