From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.gita: init at 0.7.3
Date: Mon, 11 Feb 2019 08:16:41 +0000
Message-ID: <55533.rc255405752@nixpkgs.nixlore.dev>
In-Reply-To: <55533.r201980805@nixpkgs.nixlore.dev>
References: <55533@nixpkgs.nixlore.dev> <55533.r201980805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55533#discussion_r255405752
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gita/default.nix b/pkgs/applications/version-management/gita/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +  pythonPath = with python3Packages; [
> +    pyyaml
> +  ];
> +
> +  meta = with lib; {
> +    description = "A command-line tool to manage multiple git repos";
> +    homepage = https://pypi.org/project/gita/;

```suggestion
    homepage = https://github.com/nosarthur/gita;
```
