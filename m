From: "fishi0x01" <fishi0x01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] creddump: init at 0.3
Date: Sat, 07 Mar 2020 10:55:16 +0000
Message-ID: <78483.rc389246106@nixpkgs.nixlore.dev>
In-Reply-To: <78483.rc383029886@nixpkgs.nixlore.dev>
References: <78483@nixpkgs.nixlore.dev> <78483.rc383029886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78483#discussion_r389246106
X-GitHub-Login: fishi0x01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/creddump/default.nix b/pkgs/tools/security/creddump/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    cp pwdump.py $out/bin/pwdump
> +    cp cachedump.py $out/bin/cachedump
> +    cp lsadump.py $out/bin/lsadump
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "creddump is a python tool to extract various credentials and secrets from Windows registry hives.";
> +    homepage = https://github.com/moyix/creddump;

Fixed
