From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mps-youtube: 0.2.8 -> unstable-2020-01-28
Date: Sun, 16 Feb 2020 16:23:54 +0000
Message-ID: <80269.rc379915180@nixpkgs.nixlore.dev>
In-Reply-To: <80269.patch.cc5ba544dad6@nixpkgs.nixlore.dev>
References: <80269@nixpkgs.nixlore.dev> <80269.patch.cc5ba544dad6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80269#discussion_r379915180
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mps-youtube/default.nix b/pkgs/development/python-modules/mps-youtube/default.nix
> @@ -4,14 +4,14 @@
>  
>  buildPythonPackage rec {
>    pname = "mps-youtube";
> -  version = "0.2.8";
> +  version = "2020-01-28";

convention when not following an official release:
```suggestion
  version = "unstable-2020-01-28";
```
