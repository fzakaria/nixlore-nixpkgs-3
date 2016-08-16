From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: initrd can't boot system without video out (stage-1-init dies)
Date: Tue, 16 Aug 2016 05:18:36 +0000
Message-ID: <17765.c240003470@nixpkgs.nixlore.dev>
In-Reply-To: <17765@nixpkgs.nixlore.dev>
References: <17765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17765#issuecomment-240003470
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

DEVTMPFS is enabled, and my bootargs contain `console=ttyS0,115200`and `netconsole=...` (there's some interaction between them I can't find mention of in the docs). I've attached my full kernel config in case you can think of anything else that could be wrong, because I don't think I have any way to get any more information.

I've also attached the early part of dmesg from a successful boot (`/dev/console` manually inserted into initrd).

[extracted.config.txt](https://github.com/NixOS/nixpkgs/files/419581/extracted.config.txt)
[dmesg.successful.log.txt](https://github.com/NixOS/nixpkgs/files/419582/dmesg.successful.log.txt)
