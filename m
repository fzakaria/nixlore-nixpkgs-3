From: "tebowy" <tebowy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: EFI Integration
Date: Tue, 12 Nov 2013 23:44:55 +0000
Message-ID: <1156.c28346453@nixpkgs.nixlore.dev>
In-Reply-To: <1156@nixpkgs.nixlore.dev>
References: <1156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1156#issuecomment-28346453
X-GitHub-Login: tebowy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi again folks, I'll just drop by (no, your ISOs [still](https://github.com/NixOS/nixos/issues/248) doesn't have `/efi` directory,) but I'd like to point that Gummiboot could maybe support multiple profiles: entries is its menu are just files placed in its dir, there isn't anything stopping you to make more files. As usual, Arch Wiki to the rescue: https://wiki.archlinux.org/index.php/Gummiboot . I'm not much into GRUBs workings, but Gummiboot can certainly reuse kernels & initcpios between boot entries.
