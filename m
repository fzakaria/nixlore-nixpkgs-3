From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] purple-discord: init at 2018-04-10
Date: Thu, 12 Apr 2018 09:37:13 +0000
Message-ID: <38686.rc181021566@nixpkgs.nixlore.dev>
In-Reply-To: <38686.patch.92f0d31b949b@nixpkgs.nixlore.dev>
References: <38686@nixpkgs.nixlore.dev> <38686.patch.92f0d31b949b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38686#discussion_r181021566
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17278,6 +17278,8 @@ with pkgs;
>      plugins = [];
>    };
>  
> +  pidgin-discord = callPackage ../applications/networking/instant-messengers/pidgin-plugins/pidgin-discord { };

Why are you naming it `pidgin-discord` when the repo is called `purple-discord`?
