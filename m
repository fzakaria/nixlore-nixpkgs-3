From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] GNOME updates staging
Date: Tue, 07 May 2019 16:52:34 +0000
Message-ID: <60906.rc281727284@nixpkgs.nixlore.dev>
In-Reply-To: <60906.rc280969919@nixpkgs.nixlore.dev>
References: <60906@nixpkgs.nixlore.dev> <60906.rc280969919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60906#discussion_r281727284
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/multiple-outputs.sh b/pkgs/build-support/setup-hooks/multiple-outputs.sh
> @@ -141,6 +141,7 @@ _multioutDocs() {
>      moveToOutput share/doc "${!outputDoc}"
>      moveToOutput share/gtk-doc "${!outputDevdoc}"
>      moveToOutput share/devhelp/books "${!outputDevdoc}"
> +    moveToOutput share/devhelp/references "${!outputDevdoc}"

opened https://gitlab.gnome.org/GNOME/folks/issues/108. I'll just disable them in folks until it gets figured out.
