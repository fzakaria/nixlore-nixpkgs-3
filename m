From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keepassxc: 2.2.4 -> 2.3.0
Date: Wed, 28 Feb 2018 19:36:51 +0000
Message-ID: <36133.c369357126@nixpkgs.nixlore.dev>
In-Reply-To: <36133@nixpkgs.nixlore.dev>
References: <36133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36133#issuecomment-369357126
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36133&attempt_id=be82a7d7-9d68-4d04-814a-d8e617fb7f9a)

Partial log (click to expand)
```
[ 72%] Built target testcsvparser_autogen
[ 73%] Built target testcsvparser
[ 74%] Automatic MOC, UIC and RCC for target testmerge
[ 74%] Built target testmerge_autogen
[ 74%] Built target testmerge
[ 74%] Automatic MOC, UIC and RCC for target testkdbx4
[ 74%] Built target testkdbx4_autogen
[ 76%] Built target testkdbx4
building of '/nix/store/nzdknsyi8pjfj8j20kkcmqrwbjz1wfx6-keepassxc-2.3.0.drv' timed out after 3600 seconds
[31;1merror:[0m build of '/nix/store/nzdknsyi8pjfj8j20kkcmqrwbjz1wfx6-keepassxc-2.3.0.drv' failed
```
