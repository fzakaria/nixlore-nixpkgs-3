From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pymetno: init at 0.5.0
Date: Tue, 10 Mar 2020 03:00:34 +0000
Message-ID: <78132.rc390070225@nixpkgs.nixlore.dev>
In-Reply-To: <78132.patch.66983e080c22@nixpkgs.nixlore.dev>
References: <78132@nixpkgs.nixlore.dev> <78132.patch.66983e080c22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78132#discussion_r390070225
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymetno/default.nix b/pkgs/development/python-modules/pymetno/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  propagatedBuildInputs = [ aiohttp async-timeout pytz xmltodict ];
> +
> +  pythonImportsCheck = [ "metno"];
> +
> +  meta = with stdenv.lib; {
> +    description = "A library to communicate with the met.no api";
> +    homepage = https://github.com/Danielhiversen/pyMetno/;

```suggestion
    homepage = "https://github.com/Danielhiversen/pyMetno/";
```
