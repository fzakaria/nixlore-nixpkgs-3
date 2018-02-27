From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libexttextcat: 3.4.1 -> 3.4.5
Date: Tue, 27 Feb 2018 05:40:36 +0000
Message-ID: <35765.c368754072@nixpkgs.nixlore.dev>
In-Reply-To: <35765@nixpkgs.nixlore.dev>
References: <35765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35765#issuecomment-368754072
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35765&attempt_id=466319eb-4190-4e42-826d-31be9872e68b)

Partial log (click to expand)
```
make[1]: Leaving directory '/tmp/nix-build-libexttextcat-3.4.5.drv-0/libexttextcat-3.4.5'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/z24cwnyn0qhdxr11d6bh5cjakagdj3n3-libexttextcat-3.4.5
shrinking /nix/store/z24cwnyn0qhdxr11d6bh5cjakagdj3n3-libexttextcat-3.4.5/bin/createfp
shrinking /nix/store/z24cwnyn0qhdxr11d6bh5cjakagdj3n3-libexttextcat-3.4.5/lib/libexttextcat-2.0.so.0.0.0
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/z24cwnyn0qhdxr11d6bh5cjakagdj3n3-libexttextcat-3.4.5/lib  /nix/store/z24cwnyn0qhdxr11d6bh5cjakagdj3n3-libexttextcat-3.4.5/bin 
patching script interpreter paths in /nix/store/z24cwnyn0qhdxr11d6bh5cjakagdj3n3-libexttextcat-3.4.5
/nix/store/z24cwnyn0qhdxr11d6bh5cjakagdj3n3-libexttextcat-3.4.5
checking for references to /tmp/nix-build-libexttextcat-3.4.5.drv-0 in /nix/store/z24cwnyn0qhdxr11d6bh5cjakagdj3n3-libexttextcat-3.4.5...
```
