From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luckybackup: init at 0.5.0
Date: Tue, 31 Dec 2019 13:08:09 +0000
Message-ID: <76682.rc362212514@nixpkgs.nixlore.dev>
In-Reply-To: <76682.rc361888850@nixpkgs.nixlore.dev>
References: <76682@nixpkgs.nixlore.dev> <76682.rc361888850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76682#discussion_r362212514
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2926,6 +2926,11 @@ in
>  
>    epubcheck = callPackage ../tools/text/epubcheck { };
>  
> +  luckybackup = callPackage ../tools/backup/luckybackup {
> +    inherit (qt5) qmake;

It still needs to declare qmake, right?
