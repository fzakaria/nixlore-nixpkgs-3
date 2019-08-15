From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkvtoolnix: use wrapQtApp
Date: Thu, 15 Aug 2019 18:27:48 +0000
Message-ID: <66684.rc314440015@nixpkgs.nixlore.dev>
In-Reply-To: <66684.patch.b43c368bda0d@nixpkgs.nixlore.dev>
References: <66684@nixpkgs.nixlore.dev> <66684.patch.b43c368bda0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66684#discussion_r314440015
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mkvtoolnix/default.nix b/pkgs/applications/video/mkvtoolnix/default.nix
> @@ -4,6 +4,7 @@
>  , withGUI ? true
>    , qtbase ? null
>    , qtmultimedia ? null
> +  , wrapQtAppsHook ? null

even though it's supposed to be denote it's optional, weird to see extra whitespace.

Personal preference. Don't feel strongly about it.
```suggestion
, wrapQtAppsHook ? null
```
