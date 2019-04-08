From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinentry: remove GTK3 dependency
Date: Mon, 08 Apr 2019 20:58:23 +0000
Message-ID: <59190.rc273235936@nixpkgs.nixlore.dev>
In-Reply-To: <59190.patch.ebeb1dc49dbf@nixpkgs.nixlore.dev>
References: <59190@nixpkgs.nixlore.dev> <59190.patch.ebeb1dc49dbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59190#discussion_r273235936
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4967,6 +4967,7 @@ in
>  
>    pinentry_ncurses = res.pinentry.override {
>      gtk2 = null;
> +    gcr = null;

Can you move this to `pinentry` definition so that it applies to all the frontends?
