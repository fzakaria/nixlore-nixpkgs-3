From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: On unstable channel GRUB failed with ZFS root/boot
Date: Fri, 19 Jul 2019 00:42:01 +0000
Message-ID: <63765.c513045823@nixpkgs.nixlore.dev>
In-Reply-To: <63765@nixpkgs.nixlore.dev>
References: <63765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63765#issuecomment-513045823
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having a similar issue but for me there's no option to boot the updated system, so I run `sudo nixos-rebuild switch --upgrade` and it gives me the warning about incompatible init, and then I reboot and it's still on the old build.

I also tried running just `sudo nixos rebuild boot --upgarde` and then rebooting, and the same thing happened.
