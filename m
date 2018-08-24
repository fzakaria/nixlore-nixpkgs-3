From: "ilyaigpetrov" <ilyaigpetrov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] (Installation media) Bootloader artwork refresh
Date: Fri, 24 Aug 2018 18:58:33 +0000
Message-ID: <33686.c415851871@nixpkgs.nixlore.dev>
In-Reply-To: <33686@nixpkgs.nixlore.dev>
References: <33686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33686#issuecomment-415851871
X-GitHub-Login: ilyaigpetrov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samueldr I get both on the minimal and the graphical ISOs on my early-EFI Nvidia notebook:
```sh-session
error: no suitable video mode found.
Booting in blind mode
```
It doesn't go away.
On other newer non-Nvidia notebook it works fine.
Some [gotchas](https://wiki.archlinux.org/index.php/GRUB#.22No_suitable_mode_found.22_error) may be found on the arch wiki.
If you leave me some instructions I will follow tomorrow.
Thanks for your work.
