From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] speedtest-cli: move to pythonPackages, add to home-assistant
Date: Wed, 17 Oct 2018 12:35:48 +0000
Message-ID: <48596.rc225907966@nixpkgs.nixlore.dev>
In-Reply-To: <48596.patch.d3657f676638@nixpkgs.nixlore.dev>
References: <48596@nixpkgs.nixlore.dev> <48596.patch.d3657f676638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48596#discussion_r225907966
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/speedtest-cli/default.nix b/pkgs/development/python-modules/speedtest-cli/default.nix
> @@ -0,0 +1,31 @@
> +{ pkgs

```suggestion
{ lib
```
