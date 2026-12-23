From: "payaops" <payaops@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dictator: init at 5055
Date: Wed, 23 Dec 2026 20:35:50 +0000
Message-ID: <605890.rc5038302983@nixpkgs.nixlore.dev>
In-Reply-To: <605890.rc5029337645@nixpkgs.nixlore.dev>
References: <605890@nixpkgs.nixlore.dev> <605890.rc5029337645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605890#discussion_r5038302983
X-GitHub-Login: payaops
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

removed the changelog. since commits aren't tied to a version there isn't any proper way to provide changelog. thank you for your patience and assistance
