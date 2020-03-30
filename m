From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Mon, 30 Mar 2020 16:29:54 +0000
Message-ID: <82920.rc400328683@nixpkgs.nixlore.dev>
In-Reply-To: <82920@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#discussion_r400328683
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/jitsi-meet.nix b/nixos/modules/services/networking/jitsi-meet.nix
> @@ -0,0 +1,393 @@
> [...]
> +
> +    nginx.enable = mkOption {
> +      type = bool;
> +      default = true;
> +      description = ''
> +        Whether to enable nginx virtual host that will serve the javascript application and act as
> +        a proxy for the XMPP server. Further nginx configuration can be done by adapting
> +        <option>services.nginx.virutalHosts.&lt;hostName&gt;</option>. It is highly recommended to

virutalHosts -> virtualHosts
