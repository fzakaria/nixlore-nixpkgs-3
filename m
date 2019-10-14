From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.ansible: add support for hcloud
Date: Mon, 14 Oct 2019 20:23:17 +0000
Message-ID: <71112.rc334647996@nixpkgs.nixlore.dev>
In-Reply-To: <71112.patch.f48693e59316@nixpkgs.nixlore.dev>
References: <71112@nixpkgs.nixlore.dev> <71112.patch.f48693e59316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71112#discussion_r334647996
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ansible/default.nix b/pkgs/development/python-modules/ansible/default.nix
> @@ -14,6 +14,7 @@
>  , dopy
>  , windowsSupport ? false
>  , pywinrm
> +, hcloud

since this isn't part of the install_requires on setup.py, do you mind adding a comment?
```suggestion
, hcloud # hcloud plugin
```
