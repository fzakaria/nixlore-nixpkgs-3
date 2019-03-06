From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shelldap: init at 1.4.0
Date: Wed, 06 Mar 2019 09:02:15 +0000
Message-ID: <56933.rc262846106@nixpkgs.nixlore.dev>
In-Reply-To: <56933.rc262762271@nixpkgs.nixlore.dev>
References: <56933@nixpkgs.nixlore.dev> <56933.rc262762271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56933#discussion_r262846106
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5416,6 +5416,8 @@ in
>  
>    sharutils = callPackage ../tools/archivers/sharutils { };
>  
> +  shelldap = perlPackages.Shelldap;

@volth : I think this make sense. If I do that were do you recommend to put the file? In nixpkgs/pkgs/applications/misc?
