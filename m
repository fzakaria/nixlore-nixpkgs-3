From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] programs.gnupg: Support setting the gnupg program
Date: Wed, 27 Mar 2019 13:52:02 +0000
Message-ID: <57782.rc269571738@nixpkgs.nixlore.dev>
In-Reply-To: <57782.patch.c0deb007fcf1@nixpkgs.nixlore.dev>
References: <57782@nixpkgs.nixlore.dev> <57782.patch.c0deb007fcf1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57782#discussion_r269571738
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/gnupg.nix b/nixos/modules/programs/gnupg.nix
> @@ -11,6 +11,14 @@ in
>  {
>  
>    options.programs.gnupg = {
> +    program = mkOption {

I believe it's customary to call these kind of attributes `package`.
