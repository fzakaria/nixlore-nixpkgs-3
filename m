From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RaspberryPi 3 aarch64 image doesn't boot
Date: Sun, 06 Oct 2019 22:14:37 +0000
Message-ID: <70320.c538793408@nixpkgs.nixlore.dev>
In-Reply-To: <70320@nixpkgs.nixlore.dev>
References: <70320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70320#issuecomment-538793408
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting `console=ttyS1,115200n8` in `/boot/extlinux/extlinux.conf` works for me to get a serial console.
