From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] elementary-planner: init at 2.1.1
Date: Mon, 03 Feb 2020 06:23:29 +0000
Message-ID: <78859.rc373937336@nixpkgs.nixlore.dev>
In-Reply-To: <78859.rc372986029@nixpkgs.nixlore.dev>
References: <78859@nixpkgs.nixlore.dev> <78859.rc372986029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78859#discussion_r373937336
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/elementary-planner/default.nix b/pkgs/applications/office/elementary-planner/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +    json-glib
> +    sqlite
> +    libsoup
> +    gtk3
> +    pantheon.granite
> +    webkitgtk
> +    appstream
> +    pantheon.elementary-gsettings-schemas

Actually I noticed the result never retained references to this anyway, ha but wasn't sure why not and figured better safe than sorry. Now I know!  All good re:naming, will keep that in mind.
