From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] convos: init at 4.22
Date: Sat, 06 Jun 2020 19:17:54 +0000
Message-ID: <88940.rc436293600@nixpkgs.nixlore.dev>
In-Reply-To: <88940.rc436257229@nixpkgs.nixlore.dev>
References: <88940@nixpkgs.nixlore.dev> <88940.rc436257229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88940#discussion_r436293600
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/convos.nix b/nixos/modules/services/web-apps/convos.nix
> @@ -0,0 +1,95 @@
> [...]
> +    };
> +
> +    reverseProxy = mkOption {
> +      type = types.bool;
> +      default = false;
> +      description = ''
> +        In case when running behind a reverse proxy, controls whether headers
> +        like <literal>X-Forwarded-For</literal> and <literal>X-Forwarded-Proto</literal>

Thx, updated.
