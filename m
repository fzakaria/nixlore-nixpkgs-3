From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ledger-live-desktop: init at 1.12.0
Date: Thu, 06 Jun 2019 07:32:00 +0000
Message-ID: <62753.rc291052618@nixpkgs.nixlore.dev>
In-Reply-To: <62753.patch.cbf9b5df75d6@nixpkgs.nixlore.dev>
References: <62753@nixpkgs.nixlore.dev> <62753.patch.cbf9b5df75d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62753#discussion_r291052618
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/altcoins/ledger-live-desktop/default.nix b/pkgs/applications/altcoins/ledger-live-desktop/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    chmod +x $out/bin/${pname} $out/share/${pname}
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Ledger Live (Desktop)";
> +    longDescription = ''
> +      Ledger Live (Desktop)
> +    '';

Not much point including a longDescription if it is no longer than the description
