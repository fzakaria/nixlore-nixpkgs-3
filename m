From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostwriter: init at 1.5.0
Date: Sat, 10 Feb 2018 20:08:17 +0000
Message-ID: <34815.c364686849@nixpkgs.nixlore.dev>
In-Reply-To: <34815@nixpkgs.nixlore.dev>
References: <34815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34815#issuecomment-364686849
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34815&attempt_id=9c4b21e5-35b5-493f-914b-e43ebc057c67)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/5jyirjq1ql6cmwpi8cglwkfp9w6zmh30-ghostwriter-1.5.0
shrinking /nix/store/5jyirjq1ql6cmwpi8cglwkfp9w6zmh30-ghostwriter-1.5.0/bin/ghostwriter
gzipping man pages under /nix/store/5jyirjq1ql6cmwpi8cglwkfp9w6zmh30-ghostwriter-1.5.0/share/man/
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/5jyirjq1ql6cmwpi8cglwkfp9w6zmh30-ghostwriter-1.5.0/bin
patching script interpreter paths in /nix/store/5jyirjq1ql6cmwpi8cglwkfp9w6zmh30-ghostwriter-1.5.0
checking for references to /build in /nix/store/5jyirjq1ql6cmwpi8cglwkfp9w6zmh30-ghostwriter-1.5.0...
postPatchMkspecs
postPatchMkspecs
/nix/store/5jyirjq1ql6cmwpi8cglwkfp9w6zmh30-ghostwriter-1.5.0
```
