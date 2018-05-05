From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] eid-mw: 4.1.19 -> 4.4.1
Date: Sat, 05 May 2018 22:05:06 +0000
Message-ID: <40012.c386838330@nixpkgs.nixlore.dev>
In-Reply-To: <40012@nixpkgs.nixlore.dev>
References: <40012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40012#issuecomment-386838330
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40012&attempt_id=c81d6dac-5a9b-457f-9826-069c2eb287ed)

Attempted: eid-mw

Partial log (click to expand)
```
shrinking /nix/store/nhnvq706dk314837z5yqy27j8z0y73ci-eid-mw-4.4.1/libexec/beid-askpin
shrinking /nix/store/nhnvq706dk314837z5yqy27j8z0y73ci-eid-mw-4.4.1/libexec/beid-askaccess
shrinking /nix/store/nhnvq706dk314837z5yqy27j8z0y73ci-eid-mw-4.4.1/libexec/beid-spr-askpin
shrinking /nix/store/nhnvq706dk314837z5yqy27j8z0y73ci-eid-mw-4.4.1/bin/.eid-viewer-wrapped
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nhnvq706dk314837z5yqy27j8z0y73ci-eid-mw-4.4.1/lib  /nix/store/nhnvq706dk314837z5yqy27j8z0y73ci-eid-mw-4.4.1/libexec  /nix/store/nhnvq706dk314837z5yqy27j8z0y73ci-eid-mw-4.4.1/bin
patching script interpreter paths in /nix/store/nhnvq706dk314837z5yqy27j8z0y73ci-eid-mw-4.4.1
/nix/store/nhnvq706dk314837z5yqy27j8z0y73ci-eid-mw-4.4.1/bin/eid-nssdb: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/nhnvq706dk314837z5yqy27j8z0y73ci-eid-mw-4.4.1...
/nix/store/nhnvq706dk314837z5yqy27j8z0y73ci-eid-mw-4.4.1
```
