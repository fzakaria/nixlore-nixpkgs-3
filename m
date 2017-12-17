From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop-beta: init at 1.1.0-beta.5
Date: Sun, 17 Dec 2017 04:17:44 +0000
Message-ID: <32619.rc157357172@nixpkgs.nixlore.dev>
In-Reply-To: <32619.rc157353440@nixpkgs.nixlore.dev>
References: <32619@nixpkgs.nixlore.dev> <32619.rc157353440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32619#discussion_r157357172
X-GitHub-Login: benley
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

Correct; @ixmatus is listed as maintainer for the regular non-beta Signal package, so I assumed they would desire to be listed here as well.
