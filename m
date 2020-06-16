From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Bump jedi versions (and its dependency parso)
Date: Tue, 16 Jun 2020 21:27:45 +0000
Message-ID: <86073.rc441152495@nixpkgs.nixlore.dev>
In-Reply-To: <86073@nixpkgs.nixlore.dev>
References: <86073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86073#discussion_r441152495
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jedi/default.nix b/pkgs/development/python-modules/jedi/default.nix
> @@ -2,17 +2,13 @@
> [...]
>      inherit pname version;
> -    sha256 = "e909527104a903606dd63bea6e8e888833f0ef087057829b89a18364a856f807";
> +    sha256 = "df40c97641cb943661d2db4c33c2e1ff75d491189423249e989bcea4464f3030";
>    };
>  
> -  postPatch = ''
> -    substituteInPlace requirements.txt --replace "parso==0.1.0" "parso"
> -  '';

I cherry-picked this change here: https://github.com/NixOS/nixpkgs/pull/90641/files
