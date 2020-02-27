From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mutt-trim: Init at 2020-02-26
Date: Thu, 27 Feb 2020 17:23:14 +0000
Message-ID: <81110.rc385256233@nixpkgs.nixlore.dev>
In-Reply-To: <81110.patch.a8851a396112@nixpkgs.nixlore.dev>
References: <81110@nixpkgs.nixlore.dev> <81110.patch.a8851a396112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81110#discussion_r385256233
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/mutt-trim/default.nix b/pkgs/applications/networking/mailreaders/mutt-trim/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  postFixup = ''
> +    patchShebangs $out/bin
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "unclutter and normalize quoted text in an e-mail";
> +    # no license yet

no homepage either
