From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop-beta: init at 1.1.0-beta.5
Date: Sat, 16 Dec 2017 23:02:58 +0000
Message-ID: <32619.rc157353440@nixpkgs.nixlore.dev>
In-Reply-To: <32619.patch.83ab54f51949@nixpkgs.nixlore.dev>
References: <32619@nixpkgs.nixlore.dev> <32619.patch.83ab54f51949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32619#discussion_r157353440
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/signal-desktop/beta.nix b/pkgs/applications/networking/instant-messengers/signal-desktop/beta.nix
> @@ -0,0 +1,87 @@
> [...]
> +        --replace "/opt/Signal Beta/signal-desktop-beta" $out/bin/signal-desktop-beta
> +    '';
> +
> +    meta = {
> +      description = "Signal Private Messenger for the Desktop.";
> +      homepage    = https://signal.org/;
> +      license     = lib.licenses.gpl3;
> +      maintainers = [ lib.maintainers.ixmatus ];

This is not you.

/cc @ixmatus
