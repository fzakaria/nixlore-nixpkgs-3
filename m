From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chipsec: init at 1.3.7
Date: Sun, 21 Apr 2019 23:38:36 +0000
Message-ID: <52988.rc277185278@nixpkgs.nixlore.dev>
In-Reply-To: <52988.rc277167848@nixpkgs.nixlore.dev>
References: <52988@nixpkgs.nixlore.dev> <52988.rc277167848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52988#discussion_r277185278
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -684,6 +684,9 @@ in
>  
>    chezmoi = callPackage ../tools/misc/chezmoi { };
>  
> +  # Without kernel driver, should build and work on non-linux as well

I made it clearer and explicitly pass no kernel here.
