From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.icecream: init at 2.0.0
Date: Sun, 26 Apr 2020 01:53:23 +0000
Message-ID: <86029.rc415188576@nixpkgs.nixlore.dev>
In-Reply-To: <86029.patch.d50e722bf1e7@nixpkgs.nixlore.dev>
References: <86029@nixpkgs.nixlore.dev> <86029.patch.d50e722bf1e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86029#discussion_r415188576
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/icecream/default.nix b/pkgs/development/python-modules/icecream/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +    sha256 = "16kpixl43nrn093cvkmxiq2dzd9xc73zwzkmwp0rs7x01nji8kj3";
> +  };
> +
> +  propagatedBuildInputs = [ asttokens colorama executing pygments ];
> +
> +  meta = with lib; {
> +    description = "A little library for sweet and creamy print debugging";
> +    homepage = https://github.com/gruns/icecream;

```suggestion
    homepage = "https://github.com/gruns/icecream";
```
