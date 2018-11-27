From: "lovek323" <lovek323@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scss_lint: init at 0.57.1
Date: Tue, 27 Nov 2018 21:20:26 +0000
Message-ID: <51103.rc236850524@nixpkgs.nixlore.dev>
In-Reply-To: <51103.rc236734841@nixpkgs.nixlore.dev>
References: <51103@nixpkgs.nixlore.dev> <51103.rc236734841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51103#discussion_r236850524
X-GitHub-Login: lovek323
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14959,6 +14959,8 @@ with pkgs;
>  
>    schedtool = callPackage ../os-specific/linux/schedtool { };
>  
> +  scss_lint = callPackage ../development/tools/scss_lint { };

Thanks. I'll fix.
