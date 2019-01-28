From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.moderngl: init at 5.5.0
Date: Mon, 28 Jan 2019 08:30:29 +0000
Message-ID: <54737.rc251316147@nixpkgs.nixlore.dev>
In-Reply-To: <54737.patch.f5bcd5cbbc4a@nixpkgs.nixlore.dev>
References: <54737@nixpkgs.nixlore.dev> <54737.patch.f5bcd5cbbc4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54737#discussion_r251316147
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/moderngl/default.nix b/pkgs/development/python-modules/moderngl/default.nix
> @@ -0,0 +1,29 @@
> +{ stdenv

```suggestion
{ lib
```
