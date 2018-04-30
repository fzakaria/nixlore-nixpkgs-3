From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qpdfview: port to qt5
Date: Mon, 30 Apr 2018 00:40:54 +0000
Message-ID: <37986.c385295156@nixpkgs.nixlore.dev>
In-Reply-To: <37986@nixpkgs.nixlore.dev>
References: <37986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37986#issuecomment-385295156
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37986&attempt_id=006531ed-ec10-4fa1-96fb-fa2230c07f60)

Attempted: qpdfview

Partial log (click to expand)
```
shrinking /nix/store/h4bdrmyi56hkhqfxywvp3s24khazbrvw-qpdfview-0.4.16/bin/qpdfview
gzipping man pages under /nix/store/h4bdrmyi56hkhqfxywvp3s24khazbrvw-qpdfview-0.4.16/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/h4bdrmyi56hkhqfxywvp3s24khazbrvw-qpdfview-0.4.16/lib  /nix/store/h4bdrmyi56hkhqfxywvp3s24khazbrvw-qpdfview-0.4.16/bin
patching script interpreter paths in /nix/store/h4bdrmyi56hkhqfxywvp3s24khazbrvw-qpdfview-0.4.16
checking for references to /build in /nix/store/h4bdrmyi56hkhqfxywvp3s24khazbrvw-qpdfview-0.4.16...
postPatchMkspecs
postPatchMkspecs
postPatchMkspecs
/nix/store/h4bdrmyi56hkhqfxywvp3s24khazbrvw-qpdfview-0.4.16
```
