From: "payaops" <payaops@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dictator: init at 5055
Date: Tue, 22 Dec 2026 20:21:03 +0000
Message-ID: <605890.rc5023388272@nixpkgs.nixlore.dev>
In-Reply-To: <605890.rc5017002763@nixpkgs.nixlore.dev>
References: <605890@nixpkgs.nixlore.dev> <605890.rc5017002763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605890#discussion_r5023388272
X-GitHub-Login: payaops
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dictator/package.nix b/pkgs/by-name/di/dictator/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +    description = "AI agent for Telegram for macOS that runs in an isolated Linux VM";
> +    homepage = "https://github.com/TelegramMessenger/Dictator";
> +    license = lib.licenses.mit;
> +    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> +    maintainers = with lib.maintainers; [ payaops ];
> +    mainProgram = "dictator";
> +    platforms = [ "aarch64-darwin" ];
> +  };

added commit list since telegram has no changelog
