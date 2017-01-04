From: "jgertm" <jgertm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitbucket-server-cli: init at 0.7.0
Date: Wed, 04 Jan 2017 09:25:40 +0000
Message-ID: <21616.rc94550941@nixpkgs.nixlore.dev>
In-Reply-To: <21616.rc94504096@nixpkgs.nixlore.dev>
References: <21616@nixpkgs.nixlore.dev> <21616.rc94504096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21616#discussion_r94550941
X-GitHub-Login: jgertm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/default.nix b/pkgs/applications/version-management/git-and-tools/default.nix
> @@ -22,6 +22,8 @@ in
>  rec {
>    # Try to keep this generally alphabetized
>  
> +  bitbucket-server-cli = callPackage ./bitbucket-server-cli { };

I tried to stick closely to ```gitAndTools.hub```, since I consider this tool analogous in functionality.
