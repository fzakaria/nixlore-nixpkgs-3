From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luigi: init at 2.7.9
Date: Sat, 13 Oct 2018 10:39:28 +0000
Message-ID: <47893.c429531568@nixpkgs.nixlore.dev>
In-Reply-To: <47893@nixpkgs.nixlore.dev>
References: <47893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47893#issuecomment-429531568
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47893&attempt_id=cdcb44ab-8491-43ed-b1ce-34f02056cd21)

Attempted: luigi

Partial log (click to expand)
```
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nc53vijyhqq07z75vxiydwn2fz3c61vx-luigi-2.7.9/lib  /nix/store/nc53vijyhqq07z75vxiydwn2fz3c61vx-luigi-2.7.9/bin
patching script interpreter paths in /nix/store/nc53vijyhqq07z75vxiydwn2fz3c61vx-luigi-2.7.9
checking for references to /build in /nix/store/nc53vijyhqq07z75vxiydwn2fz3c61vx-luigi-2.7.9...
wrapping `/nix/store/nc53vijyhqq07z75vxiydwn2fz3c61vx-luigi-2.7.9/bin/luigid'...
wrapping `/nix/store/nc53vijyhqq07z75vxiydwn2fz3c61vx-luigi-2.7.9/bin/luigi-grep'...
wrapping `/nix/store/nc53vijyhqq07z75vxiydwn2fz3c61vx-luigi-2.7.9/bin/luigi-deps-tree'...
wrapping `/nix/store/nc53vijyhqq07z75vxiydwn2fz3c61vx-luigi-2.7.9/bin/luigi-deps'...
wrapping `/nix/store/nc53vijyhqq07z75vxiydwn2fz3c61vx-luigi-2.7.9/bin/luigi'...
/nix/store/nc53vijyhqq07z75vxiydwn2fz3c61vx-luigi-2.7.9
```
