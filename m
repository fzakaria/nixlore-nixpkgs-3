From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: enable credential-osxkeychain for darwin
Date: Thu, 13 Oct 2016 12:29:31 +0000
Message-ID: <19459.rc83204047@nixpkgs.nixlore.dev>
In-Reply-To: <19459.patch.641a1e433a20@nixpkgs.nixlore.dev>
References: <19459@nixpkgs.nixlore.dev> <19459.patch.641a1e433a20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19459#discussion_r83204047
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git/default.nix b/pkgs/applications/version-management/git-and-tools/git/default.nix
> @@ -7,6 +7,7 @@
>  , withManual ? true
>  , pythonSupport ? true
>  , sendEmailSupport
> +, darwin

Maybe this should be a flag instead, like "osxkeychainSupport"?
