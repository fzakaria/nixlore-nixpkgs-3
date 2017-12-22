From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nrsc5: init at 20171129
Date: Fri, 22 Dec 2017 00:08:58 +0000
Message-ID: <32926.rc158405957@nixpkgs.nixlore.dev>
In-Reply-To: <32926.rc158258721@nixpkgs.nixlore.dev>
References: <32926@nixpkgs.nixlore.dev> <32926.rc158258721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32926#discussion_r158405957
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/faad2/default.nix b/pkgs/development/libraries/faad2/default.nix
> @@ -12,8 +13,11 @@ stdenv.mkDerivation rec {
>      sha256 = "1db37ydb6mxhshbayvirm5vz6j361bjim4nkpwjyhmy4ddfinmhl";
>    };
>  
> +  patches = [ optional hdcSupport ./faad2-hdc-support.patch ];

Thanks for the hint
