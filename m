From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sit: 0.3.0 -> 0.3.2
Date: Mon, 07 May 2018 15:40:57 +0000
Message-ID: <40032.rc186462241@nixpkgs.nixlore.dev>
In-Reply-To: <40032.patch.9f1017c67927@nixpkgs.nixlore.dev>
References: <40032@nixpkgs.nixlore.dev> <40032.patch.9f1017c67927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40032#discussion_r186462241
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sit/default.nix b/pkgs/applications/version-management/sit/default.nix
> @@ -1,21 +1,23 @@
> [...]
> +  cargoSha256 = "102haqix13nwcncng1s8qkw68spn6fhh3vysk2nbahw6f78zczqg";
>  
>    meta = with stdenv.lib; {
>      description = "Serverless Information Tracker";
> -    homepage = http://sit-it.org/;
> +    homepage = https://sit.sh/;
>      license = with licenses; [ asl20 /* or */ mit ];
>      maintainers = with maintainers; [ dywedir ];

Would you like to add yourself as a maintainer since you have been most active on this package recently?
