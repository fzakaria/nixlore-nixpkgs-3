From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nicotineplus: init at 1.4.1
Date: Sun, 13 Jan 2019 08:50:40 +0000
Message-ID: <53861.rc247338493@nixpkgs.nixlore.dev>
In-Reply-To: <53861.patch.080824e46580@nixpkgs.nixlore.dev>
References: <53861@nixpkgs.nixlore.dev> <53861.patch.080824e46580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53861#discussion_r247338493
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/nicotine-plus/default.nix b/pkgs/applications/networking/p2p/nicotine-plus/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +python2Packages.buildPythonApplication rec {
> +  pname = "nicotine-plus";
> +  version = "1.4.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "Nicotine-Plus";
> +    repo = "nicotine-plus";
> +    rev = "${version}";

```suggestion
    rev = version;
```
