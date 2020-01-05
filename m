From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash_unit: init at 1.6.1
Date: Sun, 05 Jan 2020 14:54:26 +0000
Message-ID: <76941.rc363098124@nixpkgs.nixlore.dev>
In-Reply-To: <76941.patch.34441168b39e@nixpkgs.nixlore.dev>
References: <76941@nixpkgs.nixlore.dev> <76941.patch.34441168b39e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76941#discussion_r363098124
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bash_unit/default.nix b/pkgs/tools/misc/bash_unit/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp bash_unit $out/bin/
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Bash unit testing enterprise edition framework for professionals !";

```suggestion
    description = "Bash unit testing enterprise edition framework for professionals";
```
