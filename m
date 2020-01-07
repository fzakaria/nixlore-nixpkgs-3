From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/freeswitch: init
Date: Tue, 07 Jan 2020 15:02:26 +0000
Message-ID: <76821.rc363789517@nixpkgs.nixlore.dev>
In-Reply-To: <76821.rc363574762@nixpkgs.nixlore.dev>
References: <76821@nixpkgs.nixlore.dev> <76821.rc363574762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76821#discussion_r363789517
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/freeswitch.nix b/nixos/modules/services/misc/freeswitch.nix
> @@ -0,0 +1,91 @@
> [...]
> +        '';
> +      };
> +      configDir = mkOption {
> +        type = types.attrsOf types.lines;
> +        default = { };
> +        description = ''
> +          Override file in FreeSWITCH config directory.
> +          Each top-level attribute denotes a file path in the configuration directory, its value is the file content.

Done. This way it's better i think, thanks!
