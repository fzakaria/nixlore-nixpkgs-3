From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cadical: init at 1.2.1
Date: Sat, 04 Apr 2020 10:48:27 +0000
Message-ID: <83224.rc403455679@nixpkgs.nixlore.dev>
In-Reply-To: <83224.rc403244635@nixpkgs.nixlore.dev>
References: <83224@nixpkgs.nixlore.dev> <83224.rc403244635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83224#discussion_r403455679
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24734,6 +24734,8 @@ in
>  
>    lingeling = callPackage ../applications/science/logic/lingeling {};
>  
> +  cadical = callPackage ../applications/science/logic/cadical {};
> +

Perfect :)
