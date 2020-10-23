From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whitebophir: init at 1.7.0 (package and service)
Date: Fri, 23 Oct 2020 12:27:04 +0000
Message-ID: <85842.rc510847678@nixpkgs.nixlore.dev>
In-Reply-To: <85842.rc430678532@nixpkgs.nixlore.dev>
References: <85842@nixpkgs.nixlore.dev> <85842.rc430678532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85842#discussion_r510847678
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/whitebophir.nix b/nixos/modules/services/web-apps/whitebophir.nix
> @@ -0,0 +1,54 @@
> [...]
> +        description = ''
> +          If enabled, start the online collaborative whiteboard server
> +          whitebophir. Persistent state will be maintained under
> +          <filename>/var/lib/whitebophir</filename>.
> +        '';
> +      };
> +
> +      package = mkOption {

Overlays still take care of this, but please feel free to keep the option if you find it valuable. As you mentioned it is a fairly common option :+1:
