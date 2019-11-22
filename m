From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.cadquery: init at 2.0RC0 & cq-editor: init at 0.1RC1
Date: Fri, 22 Nov 2019 11:13:34 +0000
Message-ID: <66254.rc349546537@nixpkgs.nixlore.dev>
In-Reply-To: <66254.patch.248fe74a8ad8@nixpkgs.nixlore.dev>
References: <66254@nixpkgs.nixlore.dev> <66254.patch.248fe74a8ad8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66254#discussion_r349546537
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-repeat/default.nix b/pkgs/development/python-modules/pytest-repeat/default.nix
> @@ -8,33 +8,29 @@
> [...]
> -    py.test
> +    pytest
>    '';
>  
> -  meta = {
> +  meta = with lib; {
>      description = "Pytest plugin for repeating tests";
>      homepage = https://github.com/pytest-dev/pytest-repeat;

```suggestion
    homepage = "https://github.com/pytest-dev/pytest-repeat";
```
