From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kde_applications: 17.12.3 -> 18.04.0
Date: Sun, 22 Apr 2018 03:25:29 +0000
Message-ID: <39257.c383352393@nixpkgs.nixlore.dev>
In-Reply-To: <39257@nixpkgs.nixlore.dev>
References: <39257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39257#issuecomment-383352393
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39257&attempt_id=9b7c7f2c-eddf-4642-86f5-9338afb792ad)

Attempted: okteta

Partial log (click to expand)
```
shrinking /nix/store/3dh084djlsdix3cdmzqf1cykqjz8css8-okteta/lib/libkasten3okteta1gui.so.0.3.1
shrinking /nix/store/3dh084djlsdix3cdmzqf1cykqjz8css8-okteta/lib/libkasten3okteta1controllers.so.0.3.1
shrinking /nix/store/3dh084djlsdix3cdmzqf1cykqjz8css8-okteta/bin/okteta
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3dh084djlsdix3cdmzqf1cykqjz8css8-okteta/lib  /nix/store/3dh084djlsdix3cdmzqf1cykqjz8css8-okteta/bin
patching script interpreter paths in /nix/store/3dh084djlsdix3cdmzqf1cykqjz8css8-okteta
/nix/store/3dh084djlsdix3cdmzqf1cykqjz8css8-okteta/bin/struct2osd: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/3dh084djlsdix3cdmzqf1cykqjz8css8-okteta...
postPatchMkspecs
postPatchMkspecs
```
