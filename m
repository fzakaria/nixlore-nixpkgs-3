From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add x2goserver module
Date: Fri, 30 Aug 2019 17:48:44 +0000
Message-ID: <65283.rc319615573@nixpkgs.nixlore.dev>
In-Reply-To: <65283.patch.f0d23b63432d@nixpkgs.nixlore.dev>
References: <65283@nixpkgs.nixlore.dev> <65283.patch.f0d23b63432d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65283#discussion_r319615573
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/x2goserver.nix b/nixos/modules/programs/x2goserver.nix
> @@ -0,0 +1,148 @@
> [...]
> +      "x2gogetservers" "x2golistdesktops" "x2golistmounts" "x2golistsessions"
> +      "x2golistsessions_root" "x2golistshadowsessions" "x2gomountdirs"
> +      "x2gopath" "x2goprint" "x2goresume-desktopsharing" "x2goresume-session"
> +      "x2goruncommand" "x2goserver-run-extensions" "x2gosessionlimit"
> +      "x2gosetkeyboard" "x2goshowblocks" "x2gostartagent"
> +      "x2gosuspend-desktopsharing" "x2gosuspend-session"
> +      "x2goterminate-desktopsharing" "x2goterminate-session"
> +      "x2goumount-session" "x2goversion"

It might not even be that bad to have to write this out, because this gives a better impression of what it all does.
