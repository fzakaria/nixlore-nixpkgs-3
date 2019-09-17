From: "davidtwco" <davidtwco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pastel: init at 0.5.3
Date: Tue, 17 Sep 2019 09:15:04 +0000
Message-ID: <68921.rc325062275@nixpkgs.nixlore.dev>
In-Reply-To: <68921.rc324888686@nixpkgs.nixlore.dev>
References: <68921@nixpkgs.nixlore.dev> <68921.rc324888686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68921#discussion_r325062275
X-GitHub-Login: davidtwco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1872,6 +1872,8 @@ in
>  
>    optar = callPackage ../tools/graphics/optar {};
>  
> +  pastel = callPackage ../applications/misc/pastel { };

Thanks! I had done this in my local configuration but it completely slipped my mind when making this PR.
