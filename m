From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.jq: init at 0.1.6
Date: Fri, 18 Jan 2019 01:55:57 +0000
Message-ID: <54014.rc248905363@nixpkgs.nixlore.dev>
In-Reply-To: <54014.patch.30ba3a17d23c@nixpkgs.nixlore.dev>
References: <54014@nixpkgs.nixlore.dev> <54014.patch.30ba3a17d23c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54014#discussion_r248905363
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jq/default.nix b/pkgs/development/python-modules/jq/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  preBuild = ''
> +    cython jq.pyx
> +  '';
> +
> +  buildInputs = [jq];
> +
> +  meta = {
> +    description = "Python bindings for jq, the flexible JSON processor.";

```suggestion
    description = "Python bindings for jq, the flexible JSON processor";
```
