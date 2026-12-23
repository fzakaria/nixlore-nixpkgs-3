From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dictator: init at 5055
Date: Wed, 23 Dec 2026 07:45:09 +0000
Message-ID: <605890.rc5029337645@nixpkgs.nixlore.dev>
In-Reply-To: <605890.patch.016dfe1c6618@nixpkgs.nixlore.dev>
References: <605890@nixpkgs.nixlore.dev> <605890.patch.016dfe1c6618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605890#discussion_r5029337645
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223074509.HSVqqQllI_-QHsA6URkrGGA0x3KNppzkS-h2NfTf3vI@z>

> diff --git a/pkgs/by-name/di/dictator/package.nix b/pkgs/by-name/di/dictator/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +      update-source-version dictator "$version"
> +    '';
> +  });
> +
> +  meta = {
> +    description = "AI agent for Telegram for macOS that runs in an isolated Linux VM";
> +    homepage = "https://github.com/TelegramMessenger/Dictator";
> +    changelog = "https://github.com/TelegramMessenger/Dictator/commits/main";

that's not a changelog. A changelog depends on the tag or version, you're using. You're already using ai. Just tell the ai to make proper changelog.
