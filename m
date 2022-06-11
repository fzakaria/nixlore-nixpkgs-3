From: "luisnquin" <luisnquin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS Manual is wrong. How to install?
Date: Sat, 11 Jun 2022 06:16:33 +0000
Message-ID: <55332.c1152865537@nixpkgs.nixlore.dev>
In-Reply-To: <55332@nixpkgs.nixlore.dev>
References: <55332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55332#issuecomment-1152865537
X-GitHub-Login: luisnquin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I got it to work by setting
> 
> ```
>   boot.loader.grub.device = "nodev";
> ```
> 
> This is obnoxiously inconsistent with what the manual dictates. This exception needs to be explained in the manual. In fact I have zero clue what it really does and why to use it. The auto-generated configuration.nix file has it in the same line as the setting:
> 
> ```
>   boot.loader.grub.device = "nodev"; # or "nodev" for efi only
> ```

Thank you very much!
