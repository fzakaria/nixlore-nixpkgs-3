From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awscli: 1.14.47 -> 1.14.50
Date: Wed, 21 Mar 2018 20:39:07 +0000
Message-ID: <37496.c375087716@nixpkgs.nixlore.dev>
In-Reply-To: <37496@nixpkgs.nixlore.dev>
References: <37496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37496#issuecomment-375087716
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37496&attempt_id=0987c87c-a99b-43dc-88c0-f8c661b79fb4)

Attempted: awscli

Partial log (click to expand)
```
/build/awscli-1.14.50
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jdsnr5692vlvgh7pdkzlw7a20b55yf7i-awscli-1.14.50
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/jdsnr5692vlvgh7pdkzlw7a20b55yf7i-awscli-1.14.50/lib  /nix/store/jdsnr5692vlvgh7pdkzlw7a20b55yf7i-awscli-1.14.50/bin
patching script interpreter paths in /nix/store/jdsnr5692vlvgh7pdkzlw7a20b55yf7i-awscli-1.14.50
checking for references to /build in /nix/store/jdsnr5692vlvgh7pdkzlw7a20b55yf7i-awscli-1.14.50...
wrapping `/nix/store/jdsnr5692vlvgh7pdkzlw7a20b55yf7i-awscli-1.14.50/bin/aws'...
wrapping `/nix/store/jdsnr5692vlvgh7pdkzlw7a20b55yf7i-awscli-1.14.50/bin/aws_completer'...
/nix/store/jdsnr5692vlvgh7pdkzlw7a20b55yf7i-awscli-1.14.50
```
