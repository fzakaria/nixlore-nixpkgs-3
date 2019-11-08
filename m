From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] cc-wrapper, bintools-wrapper: Remove now unneeded `set {+,-}u`
Date: Fri, 08 Nov 2019 17:31:50 +0000
Message-ID: <72812.rc344285969@nixpkgs.nixlore.dev>
In-Reply-To: <72812.rc343921095@nixpkgs.nixlore.dev>
References: <72812@nixpkgs.nixlore.dev> <72812.rc343921095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72812#discussion_r344285969
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glib/setup-hook.sh b/pkgs/development/libraries/glib/setup-hook.sh
> @@ -1,9 +1,11 @@
>  
>  make_glib_find_gsettings_schemas() {
> -    # For packages that need gschemas of other packages (e.g. empathy)
> -    if [ -d "$1"/share/gsettings-schemas/*/glib-2.0/schemas ]; then
> -        addToSearchPath GSETTINGS_SCHEMAS_PATH "$1/share/gsettings-schemas/"*
> +  # For packages that need gschemas of other packages (e.g. empathy)

Oh, thanks.
