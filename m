From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protonmail-bridge - add warning in description about enabling gnome-keyring
Date: Thu, 16 Aug 2018 09:19:26 +0000
Message-ID: <45108.rc210529540@nixpkgs.nixlore.dev>
In-Reply-To: <45108.patch.9058c042e3ea@nixpkgs.nixlore.dev>
References: <45108@nixpkgs.nixlore.dev> <45108.patch.9058c042e3ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45108#discussion_r210529540
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/protonmail-bridge/default.nix b/pkgs/applications/networking/protonmail-bridge/default.nix
> @@ -6,7 +6,9 @@ let
>  
>    description = ''
>      An application that runs on your computer in the background and seamlessly encrypts
> -    and decrypts your mail as it enters and leaves your computer
> +    and decrypts your mail as it enters and leaves your computer.
> +
> +    To work, gnome-keyring service must be enabled. See https://github.com/NixOS/nixpkgs/issues/45070 for details.

Is it possible to briefly summarize the details instead of adding a link?
