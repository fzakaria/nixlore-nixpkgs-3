From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] http2tcp: init at 0.5
Date: Wed, 11 Mar 2020 17:24:40 +0000
Message-ID: <81895.rc391138048@nixpkgs.nixlore.dev>
In-Reply-To: <81895.patch.c550043dc695@nixpkgs.nixlore.dev>
References: <81895@nixpkgs.nixlore.dev> <81895.patch.c550043dc695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81895#discussion_r391138048
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/http2tcp/default.nix b/pkgs/tools/networking/http2tcp/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  src = fetchurl {
> +    url = "https://www.linta.de/~aehlig/http2tcp/${pname}-${version}.tar.gz";
> +    sha256 = "34fb83c091689dee398ca80db76487e0c39abb17cef390d845ffd888009a5caa";
> +  };
> +
> +  propagatedBuildInputs = with python3Packages; [ wsgitools ];
> +
> +  format = "other";

```suggestion
```
