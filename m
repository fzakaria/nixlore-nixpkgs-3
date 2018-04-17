From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cantata: build with vlc_qt5
Date: Tue, 17 Apr 2018 04:39:01 +0000
Message-ID: <39020.c381837952@nixpkgs.nixlore.dev>
In-Reply-To: <39020@nixpkgs.nixlore.dev>
References: <39020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39020#issuecomment-381837952
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39020&attempt_id=a3193063-f81d-46f3-abd1-59770878cbc9)

Attempted: cantata

Partial log (click to expand)
```
shrinking /nix/store/4sv2088ix8jir1ykkhsvb4bnzfyfbdnc-cantata-2.2.0/lib/cantata/cantata-tags
shrinking /nix/store/4sv2088ix8jir1ykkhsvb4bnzfyfbdnc-cantata-2.2.0/lib/cantata/cantata-replaygain
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4sv2088ix8jir1ykkhsvb4bnzfyfbdnc-cantata-2.2.0/lib  /nix/store/4sv2088ix8jir1ykkhsvb4bnzfyfbdnc-cantata-2.2.0/bin
patching script interpreter paths in /nix/store/4sv2088ix8jir1ykkhsvb4bnzfyfbdnc-cantata-2.2.0
/nix/store/4sv2088ix8jir1ykkhsvb4bnzfyfbdnc-cantata-2.2.0/share/cantata/scripts/cantata-remote: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/4sv2088ix8jir1ykkhsvb4bnzfyfbdnc-cantata-2.2.0...
postPatchMkspecs
postPatchMkspecs
/nix/store/4sv2088ix8jir1ykkhsvb4bnzfyfbdnc-cantata-2.2.0
```
