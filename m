From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add the missing pyjson5 module
Date: Thu, 07 Nov 2019 23:32:02 +0000
Message-ID: <72974.rc343928258@nixpkgs.nixlore.dev>
In-Reply-To: <72974.patch.5c56c3b07181@nixpkgs.nixlore.dev>
References: <72974@nixpkgs.nixlore.dev> <72974.patch.5c56c3b07181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72974#discussion_r343928258
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyjson5/default.nix b/pkgs/development/python-modules/pyjson5/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    nosetests
> +  '';
> +
> +  meta = {
> +    description = "Python implementation of the JSON5 data format";
> +    license = lib.licenses.asl20;
> +    homepage = "https://github.com/dpranke/pyjson5";
> +    maintainers = with lib.maintainers; [ isgy ];

```suggestion
    maintainers = with maintainers; [ isgy ];
```
