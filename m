From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cligh : init at 0.3, pyGithub : init at 1.32, python-jose : init at 1.3.2
Date: Wed, 15 Mar 2017 11:09:34 +0000
Message-ID: <23914.rc106139072@nixpkgs.nixlore.dev>
In-Reply-To: <23914.patch.d3282b1b8ea9@nixpkgs.nixlore.dev>
References: <23914@nixpkgs.nixlore.dev> <23914.patch.d3282b1b8ea9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23914#discussion_r106139072
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5063,6 +5063,26 @@ in {
>      };
>    };
>  
> +  python-jose = buildPythonPackage rec {

We have a new policy for python to put python packages into a separate file and only reference them here:

See also:

```
$ chromium "file://$(nix-build --no-out-link doc)//share/doc/nixpkgs/manual.html#contributing-guidelines"
```
