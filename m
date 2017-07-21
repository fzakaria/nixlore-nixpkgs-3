From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker service: add option to do automatic pruning
Date: Fri, 21 Jul 2017 14:57:08 +0000
Message-ID: <27503.c317023935@nixpkgs.nixlore.dev>
In-Reply-To: <27503@nixpkgs.nixlore.dev>
References: <27503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27503#issuecomment-317023935
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks

Am 21.07.2017 4:55 nachm. schrieb "Franz Pletz" <notifications@github.com>:

> *@fpletz* commented on this pull request.
> ------------------------------
>
> In nixos/modules/virtualisation/docker.nix
> <https://github.com/NixOS/nixpkgs/pull/27503#discussion_r128782426>:
>
> > @@ -94,6 +94,37 @@ in
>              <command>docker</command> daemon.
>            '';
>        };
> +
> +    autoPrune = {
> +      enable = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = ''
> +          Whether to periodically prune Docker resources. If enabled, a systemd timer will run
> +          <literal>docker system prune -f</literal> once a day.
>
> Fixed in 1697684
> <https://github.com/NixOS/nixpkgs/commit/1697684591492102ba8705f62fb2509b44ad1935>
> .
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/27503#discussion_r128782426>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AAUX76jMvp_AOqv1YBmAFxKfvlCptp5aks5sQLvHgaJpZM4OdFqM>
> .
>
