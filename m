From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dictator: init at 5055
Date: Thu, 24 Dec 2026 09:05:11 +0000
Message-ID: <605890.rc5044335806@nixpkgs.nixlore.dev>
In-Reply-To: <605890.rc5029337645@nixpkgs.nixlore.dev>
References: <605890@nixpkgs.nixlore.dev> <605890.rc5029337645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605890#discussion_r5044335806
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

The package needs a changelog. (sigh) You can't just remove things that don't work on the first try. There are some guidelines here to follow. I'm not trying to bully you. I'm just bound by these guidelines, as are you.
