From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sequeler: init at 0.5.3
Date: Sat, 24 Feb 2018 19:45:16 +0000
Message-ID: <35472.rc170430528@nixpkgs.nixlore.dev>
In-Reply-To: <35472.rc170424218@nixpkgs.nixlore.dev>
References: <35472@nixpkgs.nixlore.dev> <35472.rc170424218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35472#discussion_r170430528
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/sequeler/default.nix b/pkgs/applications/misc/sequeler/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Alecaddd";
> +    repo = "sequeler";
> +    rev = "v${version}";
> +    sha256 = "0m5zwl9jfdl1dzd1ymlwx7rx5cr9fdx06sbnidaajh33z02zaph0";
> +  };
> +
> +  nativeBuildInputs = [ cmake pkgconfig vala ];

It doesn't seem to enjoy that.

```
ninja: error: loading 'build.ninja': No such file or directory
```
