From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add the tychus application
Date: Mon, 26 Nov 2018 10:40:57 +0000
Message-ID: <51047.rc236200904@nixpkgs.nixlore.dev>
In-Reply-To: <51047.patch.b200613f4e33@nixpkgs.nixlore.dev>
References: <51047@nixpkgs.nixlore.dev> <51047.patch.b200613f4e33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51047#discussion_r236200904
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -132,6 +132,8 @@ with pkgs;
>  
>    deadcode = callPackage ../development/tools/deadcode { };
>  
> +  tychus = callPackage ../development/tools/tychus { };

Should be relocated further down between `tweak` and `uhd` to respect a (vague) alphabetical order in the `### DEVELOPMENT / TOOLS` section
