From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] safety-cli: init at 0.5.1
Date: Thu, 07 May 2020 06:08:17 +0000
Message-ID: <87163.rc421260122@nixpkgs.nixlore.dev>
In-Reply-To: <87163.patch.7b9902a4da68@nixpkgs.nixlore.dev>
References: <87163@nixpkgs.nixlore.dev> <87163.patch.7b9902a4da68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87163#discussion_r421260122
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5661,6 +5661,10 @@ in {
>  
>    safe = callPackage ../development/python-modules/safe { };
>  
> +  dparse = callPackage ../development/python-modules/dparse { };

please place dparse in a somewhat more sorted location ;)
