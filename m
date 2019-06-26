From: "georgyo" <georgyo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NTPSec
Date: Wed, 26 Jun 2019 20:30:39 +0000
Message-ID: <63821.rc297853256@nixpkgs.nixlore.dev>
In-Reply-To: <63821.rc297842589@nixpkgs.nixlore.dev>
References: <63821@nixpkgs.nixlore.dev> <63821.rc297842589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63821#discussion_r297853256
X-GitHub-Login: georgyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ntpd.nix b/nixos/modules/services/networking/ntpd.nix
> @@ -88,6 +91,21 @@ in
> [...]
> +        default = "";
> +        description = ''
> +          Extra configuration directives that should be added to
> +          <literal>ntp.conf</literal>
> +        '';
> +      };
> +
> +      ntpPackage  = mkOption  {

good idea, fixed.
