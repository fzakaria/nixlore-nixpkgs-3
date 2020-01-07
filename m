From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] facette: remove
Date: Tue, 07 Jan 2020 15:13:31 +0000
Message-ID: <77078.rc363795168@nixpkgs.nixlore.dev>
In-Reply-To: <77078.rc363318097@nixpkgs.nixlore.dev>
References: <77078@nixpkgs.nixlore.dev> <77078.rc363318097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77078#discussion_r363795168
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15113,8 +15113,6 @@ in
>  
>    exim = callPackage ../servers/mail/exim { };
>  
> -  facette = callPackage ../servers/monitoring/facette { };

Done
