From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shell_cmds: init at 198
Date: Wed, 14 Dec 2016 10:08:08 +0000
Message-ID: <21133.rc92360630@nixpkgs.nixlore.dev>
In-Reply-To: <21133.patch.83c7660279ee@nixpkgs.nixlore.dev>
References: <21133@nixpkgs.nixlore.dev> <21133.patch.83c7660279ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21133#discussion_r92360630
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/default.nix b/pkgs/os-specific/darwin/apple-source-releases/default.nix
> @@ -40,6 +40,7 @@ let
>        basic_cmds    = "55";
>        adv_cmds      = "163";
>        file_cmds     = "264.1.1";
> +      shell_cmds    = "198";

The version of [10.11.6](https://opensource.apple.com/release/os-x-10116.html) is shell_cmds-187, I think this one is from 10.12.1.
