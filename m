From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] NixOS: Run Docker containers as declarative systemd services
Date: Tue, 05 Feb 2019 00:52:22 +0000
Message-ID: <55179.rc253704464@nixpkgs.nixlore.dev>
In-Reply-To: <55179.patch.258d05d543fb@nixpkgs.nixlore.dev>
References: <55179@nixpkgs.nixlore.dev> <55179.patch.258d05d543fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55179#discussion_r253704464
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/docker-containers.nix b/nixos/modules/virtualisation/docker-containers.nix
> @@ -0,0 +1,175 @@
> [...]
> +            <literal>"none"</literal> means that the container's logs will be
> +            handled as part of the systemd unit.  Setting this to
> +            <literal>"journald"</literal> will result in duplicate logging, but
> +            the container's logs will be visible to the <command>docker
> +            logs</command> command.
> +
> +            For more details and a full list of logging drivers, refer to the
> +            <a href="https://docs.docker.com/engine/reference/run/#logging-drivers---log-driver">

Probably this here, should be `<link xlink:href="https://example.com"/>`
