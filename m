From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptomator: init at 1.5.13
Date: Tue, 16 Feb 2021 21:04:46 +0000
Message-ID: <83434.rc577137075@nixpkgs.nixlore.dev>
In-Reply-To: <83434.rc576739188@nixpkgs.nixlore.dev>
References: <83434@nixpkgs.nixlore.dev> <83434.rc576739188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83434#discussion_r577137075
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/cryptomator/default.nix b/pkgs/tools/security/cryptomator/default.nix
> @@ -0,0 +1,113 @@
> [...]
> +    install -Dm644 "${./org.cryptomator.Cryptomator.png}" "$out/share/icons/hicolor/512x512/apps/org.cryptomator.Cryptomator.png"
> +  '';
> +
> +  nativeBuildInputs = [ autoPatchelfHook maven makeWrapper wrapGAppsHook ];
> +  buildInputs = [ fuse packer openjdk glib ];
> +
> +  meta = with lib; {
> +    description = "Free client-side encryption for your cloud files.";

Done
