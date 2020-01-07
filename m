From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tusk: init at v0.23.0
Date: Tue, 07 Jan 2020 11:50:22 +0000
Message-ID: <66710.rc363713363@nixpkgs.nixlore.dev>
In-Reply-To: <66710.rc319738000@nixpkgs.nixlore.dev>
References: <66710@nixpkgs.nixlore.dev> <66710.rc319738000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66710#discussion_r363713363
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/tusk/default.nix b/pkgs/applications/office/tusk/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  extraInstallCommands = "mv $out/bin/{${name},${pname}}";
> +
> +  meta = with lib; {
> +    description = "Refined Evernote desktop app";
> +    longDescription = ''
> +      Tusk is an unofficial, featureful, open source, community-driven, free Evernote app used by people in more than 140 countries. Tusk is indicated by Evernote as an alternative client for Linux environments trusted by the open source community.
> +    '';
> +    homepage = "https://klaussinani.github.io/tusk/i";

@tbenst somehow a rogue `i` was introduced to the end of this`homepage` which makes it invalid.
