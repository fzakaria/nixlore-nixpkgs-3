From: "ashgillman" <ashgillman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] pythonPackages.nipype: 0.10.0 -> 0.14.0
Date: Tue, 16 Jan 2018 08:40:10 +0000
Message-ID: <33916.rc161688331@nixpkgs.nixlore.dev>
In-Reply-To: <33916.rc161678195@nixpkgs.nixlore.dev>
References: <33916@nixpkgs.nixlore.dev> <33916.rc161678195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33916#discussion_r161688331
X-GitHub-Login: ashgillman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6196,6 +6196,26 @@ in {
>      };
>    };
>  
> +  prov = buildPythonPackage rec {

Thanks, can do
