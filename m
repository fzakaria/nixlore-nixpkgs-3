From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.starfish: init at 0.1.3
Date: Sun, 14 Jul 2019 17:53:29 +0000
Message-ID: <64692.rc303254598@nixpkgs.nixlore.dev>
In-Reply-To: <64692.patch.bd21da208b4b@nixpkgs.nixlore.dev>
References: <64692@nixpkgs.nixlore.dev> <64692.patch.bd21da208b4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64692#discussion_r303254598
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/diskcache/default.nix b/pkgs/development/python-modules/diskcache/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  checkInputs = [
> +    tox
> +  ];
> +
> +  meta = with lib; {
> +    description = "Disk Cache -- Disk and file backed persistent cache";
> +    homepage = http://www.grantjenks.com/docs/diskcache/;

```suggestion
    homepage = https://www.grantjenks.com/docs/diskcache/;
```
