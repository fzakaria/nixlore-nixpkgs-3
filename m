From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop-beta: init at 1.1.0-beta.5
Date: Mon, 18 Dec 2017 22:20:03 +0000
Message-ID: <32619.rc157616656@nixpkgs.nixlore.dev>
In-Reply-To: <32619.rc157353440@nixpkgs.nixlore.dev>
References: <32619@nixpkgs.nixlore.dev> <32619.rc157353440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32619#discussion_r157616656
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

Sure, I will add myself.  Thanks.
