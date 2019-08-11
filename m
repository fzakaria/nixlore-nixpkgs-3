From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.simplefix: init at 1.0.12
Date: Sun, 11 Aug 2019 17:08:31 +0000
Message-ID: <66395.rc312747269@nixpkgs.nixlore.dev>
In-Reply-To: <66395.patch.4756d3958b76@nixpkgs.nixlore.dev>
References: <66395@nixpkgs.nixlore.dev> <66395.patch.4756d3958b76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66395#discussion_r312747269
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/simplefix/default.nix b/pkgs/development/python-modules/simplefix/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    ${python.interpreter} -m unittest all
> +  '';
> +
> +  meta = {
> +    description = "Simple FIX Protocol implementation for Python";
> +    homepage = https://github.com/da4089/simplefix;
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ catern ];

```suggestion
    maintainers = with maintainers; [ catern ];
```
