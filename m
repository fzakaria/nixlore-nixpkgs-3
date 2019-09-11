From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/mailman: postorius & hyperkitty support
Date: Wed, 11 Sep 2019 13:32:42 +0000
Message-ID: <67951.rc323242635@nixpkgs.nixlore.dev>
In-Reply-To: <67951.rc323182353@nixpkgs.nixlore.dev>
References: <67951@nixpkgs.nixlore.dev> <67951.rc323182353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67951#discussion_r323242635
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/mailman/web.nix b/pkgs/servers/mail/mailman/web.nix
> @@ -0,0 +1,27 @@
> [...]
> +in
> +
> +stdenv.mkDerivation {
> +  name = "mailman-web-0";
> +
> +  unpackPhase = ":";
> +
> +  installPhase = ''

86f8895abbfdb3ce118e0ca971f56c7f72871e29
