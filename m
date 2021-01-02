From: "bnjmnt4n" <bnjmnt4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: greetd
Date: Sat, 02 Jan 2021 17:02:12 +0000
Message-ID: <87603.c753499989@nixpkgs.nixlore.dev>
In-Reply-To: <87603@nixpkgs.nixlore.dev>
References: <87603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87603#issuecomment-753499989
X-GitHub-Login: bnjmnt4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As someone with minimal nix and systemd knowledge, I found @bqv's [module](https://github.com/bqv/nixrc/blob/7c7d4a75f03267c96d0194e27fa3b06fff9c35cc/profiles/wayland.nix) very helpful in setting up greetd on my [system](https://github.com/bnjmnt4n/home/blob/6780163efe1128214e900f2c2cb17e83fcc7b0cf/modules/greetd.nix). Here's hoping we can land greetd and friends in nixpkgs, with an easy-to-use module for the setup. (Although, it should probably be named under a new configuration option for that, since stuffing everything under `xserver.displayManager` doesn't make sense.)
