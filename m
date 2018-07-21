From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proselint: 0.8.0 -> 0.9.0
Date: Sat, 21 Jul 2018 20:13:02 +0000
Message-ID: <43917.c406820826@nixpkgs.nixlore.dev>
In-Reply-To: <43917@nixpkgs.nixlore.dev>
References: <43917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43917#issuecomment-406820826
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43917&attempt_id=55ce2ed7-565f-429e-8ad9-ebc74d1cdd38)

Attempted: proselint

Partial log (click to expand)
```
Successfully installed proselint-0.9.0
/build/proselint-0.9.0
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vh18gr1py7lc0ldpx3yp4441fg6gjghr-proselint-0.9.0
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vh18gr1py7lc0ldpx3yp4441fg6gjghr-proselint-0.9.0/lib  /nix/store/vh18gr1py7lc0ldpx3yp4441fg6gjghr-proselint-0.9.0/bin
patching script interpreter paths in /nix/store/vh18gr1py7lc0ldpx3yp4441fg6gjghr-proselint-0.9.0
checking for references to /build in /nix/store/vh18gr1py7lc0ldpx3yp4441fg6gjghr-proselint-0.9.0...
wrapping `/nix/store/vh18gr1py7lc0ldpx3yp4441fg6gjghr-proselint-0.9.0/bin/proselint'...
/nix/store/vh18gr1py7lc0ldpx3yp4441fg6gjghr-proselint-0.9.0
```
