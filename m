From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/deluge: add autFile, config and port options
Date: Sun, 26 May 2019 14:12:28 +0000
Message-ID: <58552.rc287599662@nixpkgs.nixlore.dev>
In-Reply-To: <58552.patch.2fa256bd553e@nixpkgs.nixlore.dev>
References: <58552@nixpkgs.nixlore.dev> <58552.patch.2fa256bd553e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58552#discussion_r287599662
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/deluge.nix b/nixos/modules/services/torrent/deluge.nix
> @@ -15,50 +39,160 @@ in {
> [...]
> +            Whether to open the firewall for the ports in
> +            <option>services.deluge.config.listen_ports</option>. It only takes effet if
> +            <option>services.deluge.declarative</option> is set to
> +            <literal>true</literal>.
> +
> +            It does NOT apply to the daemon port nor the web UI port. To access those
> +            ports secuerly check the documentation
> +            https://dev.deluge-torrent.org/wiki/UserGuide/ThinClient#CreateSSHTunnel

You need to use `<link xlink:href="https://example.com"/>` for it to be clickable in the manual. Or `<link xlink:href="https://example.com">Link name</link>`
