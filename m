From: "andrewchambers" <andrewchambers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can NixOS be easier to install into baremetal?
Date: Sun, 08 Apr 2018 09:30:32 +0000
Message-ID: <38499.c379535634@nixpkgs.nixlore.dev>
In-Reply-To: <38499@nixpkgs.nixlore.dev>
References: <38499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38499#issuecomment-379535634
X-GitHub-Login: andrewchambers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The installation instructions are not bad, I just think you will continue to get complaints because the tools provided and the goal are not aligned.

The tools suggested: fdisk, gdisk are fundamentally about patitioning drives, however this is not the users goal, the end users real goal is to have a sensible install of nixos with little hassle. Most people don't want to learn about magic disk numbers/EFI/MBR. They just want it to boot. Manually typing stuff they don't care about is just a pain.

Btw, I think it is totally valid for Nixos to not care about less technical users. Having a difficult install could actually be a filter for higher quality contributors as crazy as that sounds.
