From: "alistairbill" <alistairbill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proselint: init at 0.8.0
Date: Sat, 18 Mar 2017 17:53:23 +0000
Message-ID: <23283.rc106786775@nixpkgs.nixlore.dev>
In-Reply-To: <23283.rc106786424@nixpkgs.nixlore.dev>
References: <23283@nixpkgs.nixlore.dev> <23283.rc106786424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23283#discussion_r106786775
X-GitHub-Login: alistairbill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -18901,6 +18901,8 @@ in {
>       };
>    };
>  
> +  proselint = callPackage ../tools/text/proselint { };

As this is already merged, would you like me to create another pull request? I don't seem to be able to submit further revisions on this one.
