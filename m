From: "stigok" <stigok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] convos: init at 4.22
Date: Tue, 26 May 2020 14:54:40 +0000
Message-ID: <88940.rc430475835@nixpkgs.nixlore.dev>
In-Reply-To: <88940.patch.042a2d8bafe4@nixpkgs.nixlore.dev>
References: <88940@nixpkgs.nixlore.dev> <88940.patch.042a2d8bafe4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88940#discussion_r430475835
X-GitHub-Login: stigok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/convos.nix b/nixos/modules/services/web-apps/convos.nix
> @@ -0,0 +1,95 @@
> [...]
> +    };
> +
> +    listenPort = mkOption {
> +      type = types.int;
> +      default = 3000;
> +      example = 8080;
> +      description = ''
> +        The port convos should listen on

Isn't it already implicated that it is convos that is gonna listen? Would _HTTP listen port_ or similar suffice?
