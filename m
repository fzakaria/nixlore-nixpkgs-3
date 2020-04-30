From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 20.03 will not power off on Ryzen 1700x
Date: Thu, 30 Apr 2020 11:13:44 +0000
Message-ID: <86360.c621768645@nixpkgs.nixlore.dev>
In-Reply-To: <86360@nixpkgs.nixlore.dev>
References: <86360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86360#issuecomment-621768645
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I always had the same problem with my Asus Desktop (an older AMD Athlon) (I started with 19.03 on this machine.)
Shutdown won't power off the machine (stops at "reached target shutdown"), reboot works. Forcing poweroff/reboot also works, so it is not a Kernel issue for me but rather something with systemd.
