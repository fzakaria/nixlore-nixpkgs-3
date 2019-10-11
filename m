From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add pdfrw and pagelabels
Date: Fri, 11 Oct 2019 17:43:29 +0000
Message-ID: <69637.rc334102781@nixpkgs.nixlore.dev>
In-Reply-To: <69637.patch.a14170c6b58c@nixpkgs.nixlore.dev>
References: <69637@nixpkgs.nixlore.dev> <69637.patch.a14170c6b58c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69637#discussion_r334102781
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pagelabels/default.nix b/pkgs/development/python-modules/pagelabels/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0xvzr8gz1mripwdjdlfdv58j3mhv23vpqz3d39nj1cg0dic34aca";
> +  };
> +
> +  buildInputs = [ pdfrw ];
> +

```suggestion

  # upstream doesn't contain tests
  doCheck = false;
```
