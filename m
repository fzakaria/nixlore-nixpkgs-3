From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: pythonPackages.ModernGL: init at 5.2.1
Date: Sat, 19 May 2018 13:28:29 +0000
Message-ID: <40767.rc189434514@nixpkgs.nixlore.dev>
In-Reply-To: <40767.patch.710a48aca21c@nixpkgs.nixlore.dev>
References: <40767@nixpkgs.nixlore.dev> <40767.patch.710a48aca21c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40767#discussion_r189434514
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -277,7 +277,9 @@ in {
>  
>    logster = callPackage ../development/python-modules/logster { };
>  
> -  mail-parser = callPackage ../development/python-modules/mail-parser {  };
> +  mail-parser = callPackage ../development/python-modules/mail-parser { };
> +
> +  ModernGL = callPackage ../development/python-modules/ModernGL { };

can you make the attribute lowercase
