From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixpkgs: poor mans doc blocks wip / rfc / etc
Date: Sat, 15 Jul 2017 23:54:00 +0000
Message-ID: <27394.rc127595488@nixpkgs.nixlore.dev>
In-Reply-To: <27394.patch.32928039dc69@nixpkgs.nixlore.dev>
References: <27394@nixpkgs.nixlore.dev> <27394.patch.32928039dc69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27394#discussion_r127595488
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -40,26 +65,40 @@ rec {
> [...]
> -     `foldl op nul [x_1 x_2 ... x_n] == op (... (op (op nul x_1) x_2) ... x_n)`.
> -
> -     Type:
> -       foldl :: (b -> a -> b) -> b -> [a] -> b
> +  docs.fold = mkDoc {
> +    description = ''
> +      <literal>fold</literal> is a deprecated alias of
> +      <literal>foldr</literal>.

what would you think of using a markdown syntax instead?
