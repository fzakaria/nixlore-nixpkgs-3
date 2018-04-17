From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel: fix boot.consoleLogLevel description
Date: Tue, 17 Apr 2018 01:46:07 +0000
Message-ID: <39031.rc181932287@nixpkgs.nixlore.dev>
In-Reply-To: <39031.rc181931973@nixpkgs.nixlore.dev>
References: <39031@nixpkgs.nixlore.dev> <39031.rc181931973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39031#discussion_r181932287
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/kernel.nix b/nixos/modules/system/boot/kernel.nix
> @@ -77,8 +77,8 @@ in
>        type = types.int;
>        default = 4;
>        description = ''
> -        The kernel console log level.  Log messages with a priority
> -        numerically less than this will not appear on the console.
> +        The kernel console `loglevel`. All Kernel Messages with a log level smaller

fixed
