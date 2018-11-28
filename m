From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlcheck: init at 1.2
Date: Wed, 28 Nov 2018 12:44:01 +0000
Message-ID: <51164.rc237067700@nixpkgs.nixlore.dev>
In-Reply-To: <51164.patch.3ba355b0ba5f@nixpkgs.nixlore.dev>
References: <51164@nixpkgs.nixlore.dev> <51164.patch.3ba355b0ba5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51164#discussion_r237067700
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1676,6 +1676,8 @@ with pkgs;
>  
>    sqlint = callPackage ../development/tools/sqlint { };
>  
> +  sqlcheck = callPackage ../development/tools/sqlcheck { };

It should be further down in the `### DEVELOPMENT / TOOLS` section, right before `sqlitebrowser`

Also your default.nix could live under `development/tools/database/sqlcheck/` bat that's a minor nitpick.
