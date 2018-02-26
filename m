From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmtcp: 2.5.1 -> 2.5.2
Date: Mon, 26 Feb 2018 04:24:21 +0000
Message-ID: <35616.c368386642@nixpkgs.nixlore.dev>
In-Reply-To: <35616@nixpkgs.nixlore.dev>
References: <35616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35616#issuecomment-368386642
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35616&attempt_id=6e285708-0106-46ba-aee9-7894e04f9506)

Partial log (click to expand)
```
checking for gcl... no
checking for matlab... no
checking for matlab... no
checking linux/version.h usability... no
checking linux/version.h presence... no
checking for linux/version.h... no
configure: error: #include: <linux/version.h> not found: consider adding linux-libc-dev pkg

builder for '/nix/store/0ca2cr8sdmbxjswcwwd5bmm8fjjz7f9x-dmtcp-2.5.2.drv' failed with exit code 1
error: build of '/nix/store/0ca2cr8sdmbxjswcwwd5bmm8fjjz7f9x-dmtcp-2.5.2.drv' failed
```
