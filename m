From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] img2pdf init at 0.3.1
Date: Thu, 09 Aug 2018 20:10:31 +0000
Message-ID: <44833.rc209062744@nixpkgs.nixlore.dev>
In-Reply-To: <44833.patch.363173e14a2a@nixpkgs.nixlore.dev>
References: <44833@nixpkgs.nixlore.dev> <44833.patch.363173e14a2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44833#discussion_r209062744
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16856,6 +16856,10 @@ with pkgs;
>  
>    inherit (nodePackages) imapnotify;
>  
> +  img2pdf = callPackage ../applications/misc/img2pdf {
> +    inherit (python3Packages) buildPythonApplication fetchPypi;

not necessary if you do as suggested above
