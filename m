From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] regextester: 0.1.7 -> 1.0.1
Date: Tue, 30 Oct 2018 13:21:27 +0000
Message-ID: <49431.rc229301527@nixpkgs.nixlore.dev>
In-Reply-To: <49431.rc229285624@nixpkgs.nixlore.dev>
References: <49431@nixpkgs.nixlore.dev> <49431.rc229285624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49431#discussion_r229301527
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/regextester/default.nix b/pkgs/applications/misc/regextester/default.nix
> @@ -3,47 +3,51 @@
> [...]
> -    cmake
> +    meson
>      ninja
>      gettext
> +    gobjectIntrospection
>      libxml2
> -    elementary-cmake-modules
> +    vala

Maybe with a comment that it is supposed to be changed to `elementary.vala` once the elementary attribute set is merged.
