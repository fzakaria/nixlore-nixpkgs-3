From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tw-rs: init at 0.1.26
Date: Fri, 05 May 2017 08:10:24 +0000
Message-ID: <25514.rc114948296@nixpkgs.nixlore.dev>
In-Reply-To: <25514.patch.4dd466bc0eae@nixpkgs.nixlore.dev>
References: <25514@nixpkgs.nixlore.dev> <25514.patch.4dd466bc0eae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25514#discussion_r114948296
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tw-rs/default.nix b/pkgs/misc/tw-rs/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    cp -p target/release/tw $out/bin/
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Twitter command-line interface written in rust";
> +    homepage = https://github.com/vmchale/tw-rs;
> +    license = licenses.bsd3;
> +    #maintainers = with maintainers; [ gebner ];

Since this is your project, do you want to maintain this?
