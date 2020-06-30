From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.tinydns: Extend module with typed DNS records
Date: Tue, 30 Jun 2020 08:48:24 +0000
Message-ID: <50891.rc447519234@nixpkgs.nixlore.dev>
In-Reply-To: <50891.rc447375500@nixpkgs.nixlore.dev>
References: <50891@nixpkgs.nixlore.dev> <50891.rc447375500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50891#discussion_r447519234
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tinydns.nix b/nixos/modules/services/networking/tinydns.nix
> @@ -1,55 +1,279 @@
> [...]
> +              <para><literal>TXT</literal> has two mandatory arguments; the
> +              requested service and a data field in the format that the service
> +              requires.</para>
> +
> +              <para><literal>URI</literal> has four mandatory arguments; the
> +              requested service, a priority (int), a weight (int), and a target.
> +            '';
> +            example = literalExample ''

Thanks, I missed the inner pair of double-single quotes.
