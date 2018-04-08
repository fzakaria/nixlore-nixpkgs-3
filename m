From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xmlcopyeditor: init at 1.2.1.3
Date: Sun, 08 Apr 2018 22:55:37 +0000
Message-ID: <38545.rc179964741@nixpkgs.nixlore.dev>
In-Reply-To: <38545.patch.9d959575e2ea@nixpkgs.nixlore.dev>
References: <38545@nixpkgs.nixlore.dev> <38545.patch.9d959575e2ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38545#discussion_r179964741
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18690,6 +18690,11 @@ with pkgs;
>  
>    xmacro = callPackage ../tools/X11/xmacro { };
>  
> +  xmlcopyeditor = callPackage ../applications/editors/xmlcopyeditor {
> +    libxml = libxml2;
> +    wxwidgets = wxGTK;

Change the arguments `libxml`/`wxwidgets` to `libxml2`/`wxGTK` at the top of `default.nix` instead.
