From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] VIM: module
Date: Sat, 25 Feb 2017 07:15:28 +0000
Message-ID: <23089.rc103073431@nixpkgs.nixlore.dev>
In-Reply-To: <23089.patch.7ec2ced09cdb@nixpkgs.nixlore.dev>
References: <23089@nixpkgs.nixlore.dev> <23089.patch.7ec2ced09cdb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23089#discussion_r103073431
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/vim.nix b/nixos/modules/programs/vim.nix
> @@ -11,14 +11,21 @@ in {
>        default = false;
>        example = true;
>        description = ''
> -        When enabled, installs vim and configures vim to be the default editor
> -        using the EDITOR environment variable.
> +      When enabled, installs vim and configures vim to be the default editor
> +      using the EDITOR environment variable.

The indention was right before. Please revert.
