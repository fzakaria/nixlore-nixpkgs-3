From: "elohmeier" <elohmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.weasyprint: init at 45
Date: Fri, 19 Apr 2019 13:50:26 +0000
Message-ID: <57377.rc276991422@nixpkgs.nixlore.dev>
In-Reply-To: <57377.rc275561881@nixpkgs.nixlore.dev>
References: <57377@nixpkgs.nixlore.dev> <57377.rc275561881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57377#discussion_r276991422
X-GitHub-Login: elohmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4377,6 +4377,8 @@ in {
>  
>    uritemplate = callPackage ../development/python-modules/uritemplate { };
>  
> +  weasyprint = callPackage ../development/python-modules/weasyprint { };

Thanks for taking a look, I've fixed that!
