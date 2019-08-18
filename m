From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ocrmypdf: init
Date: Sun, 18 Aug 2019 02:05:40 +0000
Message-ID: <65775.rc314965596@nixpkgs.nixlore.dev>
In-Reply-To: <65775.patch.d69040e9c4b0@nixpkgs.nixlore.dev>
References: <65775@nixpkgs.nixlore.dev> <65775.patch.d69040e9c4b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65775#discussion_r314965596
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-xmp-toolkit/default.nix b/pkgs/development/python-modules/python-xmp-toolkit/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  # PyPi has version 2.0.1; the tests fail
> +  # There are commits for a 2.0.2 release that was never published
> +  # Not to github, not to PyPi
> +  # This is the latest commit from Jun 29, 2017 (as of Mar 13, 2019)
> +  # It includes the commits for the unreleased version 2.0.2 and more
> +  # Tests pass with this version
> +  src = fetchFromGitHub {
> +    owner = "python-xmp-toolkit";

```suggestion
    owner = pname;
```
