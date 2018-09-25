From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] batctl: 2018.2 -> 2018.3
Date: Tue, 25 Sep 2018 15:38:54 +0000
Message-ID: <47341.c424394142@nixpkgs.nixlore.dev>
In-Reply-To: <47341@nixpkgs.nixlore.dev>
References: <47341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47341#issuecomment-424394142
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47341&attempt_id=500328a0-5a68-4273-81c8-a8a31d7a39bb)

Attempted: batctl

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kbfs2jd7g8kj148c8sb2xbxl1mzbdc4r-batctl-2018.3
shrinking /nix/store/kbfs2jd7g8kj148c8sb2xbxl1mzbdc4r-batctl-2018.3/sbin/batctl
gzipping man pages under /nix/store/kbfs2jd7g8kj148c8sb2xbxl1mzbdc4r-batctl-2018.3/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kbfs2jd7g8kj148c8sb2xbxl1mzbdc4r-batctl-2018.3/sbin
patching script interpreter paths in /nix/store/kbfs2jd7g8kj148c8sb2xbxl1mzbdc4r-batctl-2018.3
checking for references to /build in /nix/store/kbfs2jd7g8kj148c8sb2xbxl1mzbdc4r-batctl-2018.3...
moving /nix/store/kbfs2jd7g8kj148c8sb2xbxl1mzbdc4r-batctl-2018.3/sbin/* to /nix/store/kbfs2jd7g8kj148c8sb2xbxl1mzbdc4r-batctl-2018.3/bin
/nix/store/kbfs2jd7g8kj148c8sb2xbxl1mzbdc4r-batctl-2018.3
```
