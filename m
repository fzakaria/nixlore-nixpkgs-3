From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wireguard module issue / upgrade 18.09 -> 19.03
Date: Tue, 19 Feb 2019 17:27:35 +0000
Message-ID: <56040.c465230116@nixpkgs.nixlore.dev>
In-Reply-To: <56040@nixpkgs.nixlore.dev>
References: <56040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56040#issuecomment-465230116
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you need to reboot to apply a kernel update? Compare the kernel versions:
```
file -L /run/current-system/kernel
```
and
```
uname -r
```
