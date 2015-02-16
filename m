From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update QEMU Nixos Virtual Machine
Date: Mon, 16 Feb 2015 21:13:20 +0000
Message-ID: <5995.c74573248@nixpkgs.nixlore.dev>
In-Reply-To: <5995@nixpkgs.nixlore.dev>
References: <5995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5995#issuecomment-74573248
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, that makes sense... the root filesystem was always read/write, but now you're making the boot filesystem read/write when it needs to be.

Also, now that I tried out your commit, I realize what you mean by boot menu... I thought you meant grub, but I guess you mean the thing that came before grub.

Great work; I'll go ahead and merge it!
