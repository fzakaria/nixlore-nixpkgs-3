From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whirlpool-gui: init at 0.10.1
Date: Sun, 05 Apr 2020 13:55:32 +0000
Message-ID: <83851.rc403705301@nixpkgs.nixlore.dev>
In-Reply-To: <83851.patch.114c950a1131@nixpkgs.nixlore.dev>
References: <83851@nixpkgs.nixlore.dev> <83851.patch.114c950a1131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83851#discussion_r403705301
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/whirlpool-gui/default.nix b/pkgs/applications/blockchains/whirlpool-gui/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +    extraEntries = ''
> +      StartupWMClass=whrilpool-gui
> +    '';
> +  };
> +
> +  meta = {
> +    description = "Desktop GUI for Whirlpool by Samourai-Wallet";
> +    homepage = https://www.samouraiwallet.com/whirlpool;

Quote for https://github.com/NixOS/rfcs/pull/45
