From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aerc: init at 0.1.0
Date: Tue, 04 Jun 2019 14:58:55 +0000
Message-ID: <62648.rc290342982@nixpkgs.nixlore.dev>
In-Reply-To: <62648.patch.2571c87a6c97@nixpkgs.nixlore.dev>
References: <62648@nixpkgs.nixlore.dev> <62648.patch.2571c87a6c97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62648#discussion_r290342982
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/aerc/default.nix b/pkgs/applications/networking/mailreaders/aerc/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  meta = with stdenv.lib; {
> +    description = "aerc is an email client for your terminal";
> +    maintainers = with maintainers; [
> +      # TODO: find a maintainer
> +    ];
> +    license = licenses.mit;
> +    platforms = platforms.unix;

homepage?
