From: "josh1703658784" <josh1703658784@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mackup: init at 0.8.16
Date: Tue, 20 Feb 2018 05:06:04 +0000
Message-ID: <35163.rc169218405@nixpkgs.nixlore.dev>
In-Reply-To: <35163.rc169042486@nixpkgs.nixlore.dev>
References: <35163@nixpkgs.nixlore.dev> <35163.rc169042486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35163#discussion_r169218405
X-GitHub-Login: josh1703658784
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3431,6 +3431,8 @@ with pkgs;
>  
>    macchanger = callPackage ../os-specific/linux/macchanger { };
>  
> +  mackup = callPackage ../tools/backup/mackup { };

Hey, thanks for the feedback. I'll try to get to this in the next day or two.
