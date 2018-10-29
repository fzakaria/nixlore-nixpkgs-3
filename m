From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] R: give details on test failure
Date: Mon, 29 Oct 2018 10:02:11 +0000
Message-ID: <49378.c433852425@nixpkgs.nixlore.dev>
In-Reply-To: <49378@nixpkgs.nixlore.dev>
References: <49378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49378#issuecomment-433852425
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49378&attempt_id=8f365e71-1ca1-4c7d-a50e-9afdeaeb90bf)

Attempted: R

Partial log (click to expand)
```
shrinking /nix/store/9naywf8sr76qrxwph2ar7azkh3pqf9l2-R-3.5.1/lib/R/modules/internet.so
shrinking /nix/store/9naywf8sr76qrxwph2ar7azkh3pqf9l2-R-3.5.1/lib/R/modules/R_de.so
shrinking /nix/store/9naywf8sr76qrxwph2ar7azkh3pqf9l2-R-3.5.1/lib/R/modules/lapack.so
shrinking /nix/store/9naywf8sr76qrxwph2ar7azkh3pqf9l2-R-3.5.1/bin/Rscript
gzipping man pages under /nix/store/9naywf8sr76qrxwph2ar7azkh3pqf9l2-R-3.5.1/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9naywf8sr76qrxwph2ar7azkh3pqf9l2-R-3.5.1/lib  /nix/store/9naywf8sr76qrxwph2ar7azkh3pqf9l2-R-3.5.1/bin
patching script interpreter paths in /nix/store/9naywf8sr76qrxwph2ar7azkh3pqf9l2-R-3.5.1
checking for references to /build in /nix/store/9naywf8sr76qrxwph2ar7azkh3pqf9l2-R-3.5.1...
/nix/store/9naywf8sr76qrxwph2ar7azkh3pqf9l2-R-3.5.1
```
