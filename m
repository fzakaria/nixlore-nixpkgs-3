From: "mdlayher" <mdlayher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana: 6.7.3 -> 7.0.0
Date: Thu, 21 May 2020 15:56:25 +0000
Message-ID: <88242.rc428748888@nixpkgs.nixlore.dev>
In-Reply-To: <88242.patch.3d2def38ae89@nixpkgs.nixlore.dev>
References: <88242@nixpkgs.nixlore.dev> <88242.patch.3d2def38ae89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88242#discussion_r428748888
X-GitHub-Login: mdlayher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
> @@ -424,6 +424,14 @@ systemd.services.nginx.serviceConfig.ReadWritePaths = [ "/var/www" ];
> [...]
>     </para>
>     </listitem>
> +   <listitem>
> +    <para>
> +     Grafana received a major update to version 7.x. A plugin is now needed for
> +     image rendering support, and plugins must now be signed by default. More
> +     information can be found
> +     <link xlink:href="https://grafana.com/docs/grafana/latest/installation/upgrading/#upgrading-to-v7-0">here</link>.

Nit: I would consider replacing "here" with "in the Grafana documentation" or similar for better visibility than a 4-character word can provide.
