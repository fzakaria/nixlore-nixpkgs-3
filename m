From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyscroll: init at 2.19.2
Date: Thu, 17 Oct 2019 00:12:47 +0000
Message-ID: <71257.rc335762710@nixpkgs.nixlore.dev>
In-Reply-To: <71257.patch.cdd90df72842@nixpkgs.nixlore.dev>
References: <71257@nixpkgs.nixlore.dev> <71257.patch.cdd90df72842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71257#discussion_r335762710
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyscroll/default.nix b/pkgs/development/python-modules/pyscroll/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +
> +  propagatedBuildInputs = [ pygame ];
> +
> +  meta = {
> +    homepage = "https://github.com/bitcraft/pyscroll";
> +    description = "Python library for scrolling games with animated maps in pygame";
> +    license = lib.licenses.lgpl3;
> +    maintainers = with lib.maintainers; [ geistesk ];

```suggestion
    maintainers = with maintainers; [ geistesk ];
```
