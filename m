From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mycli: 1.19.0 -> 1.20.1
Date: Wed, 09 Oct 2019 17:34:40 +0000
Message-ID: <70834.rc333141570@nixpkgs.nixlore.dev>
In-Reply-To: <70834.patch.69894edacd56@nixpkgs.nixlore.dev>
References: <70834@nixpkgs.nixlore.dev> <70834.patch.69894edacd56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70834#discussion_r333141570
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/mycli/default.nix b/pkgs/tools/admin/mycli/default.nix
> @@ -38,5 +36,6 @@ buildPythonApplication rec {
>      '';
>      homepage = http://mycli.net;
>      license = lib.licenses.bsd3;
> +    maintainers = [ lib.maintainers.jojosch ];

in case others want to join in on the fun.
```suggestion
    maintainers = with lib.maintainers; [ jojosch ];
```
