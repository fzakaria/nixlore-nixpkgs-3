From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add rusty-tags 3.5.1 release
Date: Sat, 28 Nov 2020 02:08:07 +0000
Message-ID: <62557.rc531822048@nixpkgs.nixlore.dev>
In-Reply-To: <62557.patch.de77922751f8@nixpkgs.nixlore.dev>
References: <62557@nixpkgs.nixlore.dev> <62557.patch.de77922751f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62557#discussion_r531822048
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/rusty-tags/default.nix b/pkgs/development/tools/misc/rusty-tags/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  cargoSha256 = "1llnlr2i1xncwm55c5sg0h6fyv9991xh8iw8acyfgi5a79ylcpb6";
> +
> +  meta = with lib; {
> +    description = "Create ctags/etags for a cargo project and all of its dependencies";
> +    homepage = https://github.com/dan-t/rusty-tags;
> +    license = with licenses; [ bsd3 ];
> +    maintainers = with maintainers; [ danielakhterov ];
> +    platforms = platforms.all;

This is not required here.
