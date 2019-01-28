From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gajim: 1.0.3 -> 1.1.2
Date: Mon, 28 Jan 2019 15:34:59 +0000
Message-ID: <54817.rc251465834@nixpkgs.nixlore.dev>
In-Reply-To: <54817.patch.32b3615f6001@nixpkgs.nixlore.dev>
References: <54817@nixpkgs.nixlore.dev> <54817.patch.32b3615f6001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54817#discussion_r251465834
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/gajim/default.nix b/pkgs/applications/networking/instant-messengers/gajim/default.nix
> @@ -12,16 +21,14 @@
>  , extraPythonPackages ? pkgs: [], pythonPackages
>  }:
>  
> -with lib;
> -
>  buildPythonApplication rec {
>    name = "gajim-${version}";

```suggestion
  pname = "gajim";
```
