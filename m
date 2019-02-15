From: "dywedir" <dywedir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] k6: init at 0.23.1
Date: Fri, 15 Feb 2019 19:32:01 +0000
Message-ID: <55824.rc257364101@nixpkgs.nixlore.dev>
In-Reply-To: <55824.patch.7d4b124786de@nixpkgs.nixlore.dev>
References: <55824@nixpkgs.nixlore.dev> <55824.patch.7d4b124786de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55824#discussion_r257364101
X-GitHub-Login: dywedir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/k6/default.nix b/pkgs/development/tools/k6/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  };
> +
> +  subPackages = [ "./" ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://k6.io/;
> +    description = "A modern load testing tool, using Go and JavaScript";
> +    license = licenses.agpl3;

```suggestion
    license = licenses.agpl3Plus;
```
