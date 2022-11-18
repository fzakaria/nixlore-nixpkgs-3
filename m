From: "jicksaw" <jicksaw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't unpack cudatoolkit on Ubuntu due to systemd per-user tmpfs sizing
Date: Fri, 18 Nov 2022 23:53:14 +0000
Message-ID: <31133.c1320668810@nixpkgs.nixlore.dev>
In-Reply-To: <31133@nixpkgs.nixlore.dev>
References: <31133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31133#issuecomment-1320668810
X-GitHub-Login: jicksaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still an issue, ran into it with Poetry trying to unpack Pytorch

> Resolving dependencies... Downloading https://download.pytorch.org/whl/cu116/torch-1.13.0%2Bcu116-cp310-cp310-linux_x86_64.whl  20% (31.9s)
>
> [Errno 28] No space left on device
