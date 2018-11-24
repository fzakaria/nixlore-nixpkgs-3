From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyCA: init at 2.1
Date: Sat, 24 Nov 2018 04:41:17 +0000
Message-ID: <50834.rc236032264@nixpkgs.nixlore.dev>
In-Reply-To: <50834.patch.fbbfc7a36f89@nixpkgs.nixlore.dev>
References: <50834@nixpkgs.nixlore.dev> <50834.patch.fbbfc7a36f89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50834#discussion_r236032264
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sdnotify/default.nix b/pkgs/development/python-modules/sdnotify/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +   sha256 = "1wdrdg2j16pmqhk0ify20s5pngijh7zc6hyxhh8w8v5k8v3pz5vk";
> +    inherit pname version;
> +  };
> +
> +  meta = with stdenv.lib; {
> +    description = "A pure Python implementation of systemd's service notification protocol";
> +    homepage = https://github.com/bb4242/sdnotify;
> +    license     = licenses.mit;

```suggestion
    license = licenses.mit;
```
