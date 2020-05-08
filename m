From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Init privacyIDEA packages and modules
Date: Fri, 08 May 2020 17:46:50 +0000
Message-ID: <85687.rc422279823@nixpkgs.nixlore.dev>
In-Reply-To: <85687.rc412358182@nixpkgs.nixlore.dev>
References: <85687@nixpkgs.nixlore.dev> <85687.rc412358182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85687#discussion_r422279823
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -3195,6 +3197,9 @@ in {
>  
>    priority = callPackage ../development/python-modules/priority { };
>  
> +  privacyidea = callPackage ../servers/privacyidea { };

I'll move it
