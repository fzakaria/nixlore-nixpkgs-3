From: "BernardNotarianni" <BernardNotarianni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: i3status needs a default configuration file
Date: Sun, 02 Aug 2015 14:36:07 +0000
Message-ID: <5093.c127031406@nixpkgs.nixlore.dev>
In-Reply-To: <5093@nixpkgs.nixlore.dev>
References: <5093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5093#issuecomment-127031406
X-GitHub-Login: BernardNotarianni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After playing few days with Nixos I think I will not further investigage on this issue. I have the feeling the philosophy of the OS is to put the less possible in `/etc`.

However, after installing the package as user with `nix-env -i i3status` the file is available in `~/.nix-profile/etc`, hence we can either symlink it from here or copy it for customisation as suggested by @domenkozar.
