From: "LEXUGE" <LEXUGE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] smartdns: init at 30
Date: Tue, 25 Feb 2020 15:47:26 +0000
Message-ID: <80931.rc383964517@nixpkgs.nixlore.dev>
In-Reply-To: <80931.rc383945723@nixpkgs.nixlore.dev>
References: <80931@nixpkgs.nixlore.dev> <80931.rc383945723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80931#discussion_r383964517
X-GitHub-Login: LEXUGE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/smartdns/default.nix b/pkgs/tools/networking/smartdns/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  };
> +
> +  buildInputs = [ openssl ];
> +
> +  patches = [
> +    (fetchpatch {
> +      url =
> +        "https://git.archlinux.org/svntogit/community.git/plain/trunk/systemd.patch?h=packages/smartdns";

https://github.com/pymumu/smartdns/issues/390
reported
