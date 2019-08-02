From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] litecli: 1.0.0 -> 1.1.0
Date: Fri, 02 Aug 2019 20:55:57 +0000
Message-ID: <65809.rc310295214@nixpkgs.nixlore.dev>
In-Reply-To: <65809.patch.f8a50fcca314@nixpkgs.nixlore.dev>
References: <65809@nixpkgs.nixlore.dev> <65809.patch.f8a50fcca314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65809#discussion_r310295214
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/litecli/default.nix b/pkgs/development/tools/database/litecli/default.nix
> @@ -2,15 +2,15 @@
> [...]
>  
>    src = python3Packages.fetchPypi {
>      inherit pname version;
> -    sha256 = "0s5a6r5q09144cc5169snwis5i2jrh3z2g4mw9wi2fsjxyhgpwq5";
> +    sha256 = "0cqil2cmnbw0jvb14v6kbr7l9yarfgy253cbb8v9znp0l4qfs7ra";
>    };
>  
>    # fixes tests https://github.com/dbcli/litecli/pull/53

Can you please remove this, given it has been merged into the 1.1.0 release?
