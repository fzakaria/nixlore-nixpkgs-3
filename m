From: "jamescostian" <jamescostian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Blank screen after choosing NixOS on LiveCD
Date: Mon, 18 Nov 2019 03:20:55 +0000
Message-ID: <5829.c554834118@nixpkgs.nixlore.dev>
In-Reply-To: <5829@nixpkgs.nixlore.dev>
References: <5829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5829#issuecomment-554834118
X-GitHub-Login: jamescostian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One more data point: I tried to install NixOS on a Dell Inspiron 9571 for a very long time. I switched from RAID to AHCI and disabled secure boot, but neither were good enough.

First I tried with the graphical live cd, and was unable to get past grub, even with `nomodeset`, `debug`, and `acpi=off`, as well as different combinations of them - no errors or anything, it just would not work. Next, I tried with the minimal installer - no dice. Combinations of `nomodeset`, `debug`, `acpi=off` didn't help either.

After all of this, I tried using the gist posted above to install using Ubuntu (very good stuff, aside from a few mistakes). I was surprised that Ubuntu's live CD worked out of the box, while nix's didn't.
