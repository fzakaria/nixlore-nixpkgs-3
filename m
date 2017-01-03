From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitbucket-server-cli: init at 0.7.0
Date: Tue, 03 Jan 2017 23:14:48 +0000
Message-ID: <21616.rc94504096@nixpkgs.nixlore.dev>
In-Reply-To: <21616.patch.07482212ce48@nixpkgs.nixlore.dev>
References: <21616@nixpkgs.nixlore.dev> <21616.patch.07482212ce48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21616#discussion_r94504096
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/default.nix b/pkgs/applications/version-management/git-and-tools/default.nix
> @@ -22,6 +22,8 @@ in
>  rec {
>    # Try to keep this generally alphabetized
>  
> +  bitbucket-server-cli = callPackage ./bitbucket-server-cli { };

I wonder if this would be better in all-packages?
