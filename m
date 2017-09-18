From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot create efi boot entry - No space left on device
Date: Mon, 18 Sep 2017 10:00:29 +0000
Message-ID: <27821.c330175873@nixpkgs.nixlore.dev>
In-Reply-To: <27821@nixpkgs.nixlore.dev>
References: <27821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27821#issuecomment-330175873
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, I found the above workaround in the following Arch wiki page: https://wiki.archlinux.org/index.php/Unified_Extensible_Firmware_Interface

Specifically, it says:

> If any userspace tool is unable to modify efi variables data, check for existence of /sys/firmware/efi/efivars/dump-* files. If they exist, delete them, reboot and retry again.

Although for me, it isn't necessary to reboot.
