From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ssmtp: use the authPassFile option instead of authPass
Date: Sun, 26 Mar 2017 11:40:34 +0000
Message-ID: <24331.rc108058394@nixpkgs.nixlore.dev>
In-Reply-To: <24331.rc108056183@nixpkgs.nixlore.dev>
References: <24331@nixpkgs.nixlore.dev> <24331.rc108056183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24331#discussion_r108058394
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ssmtp/default.nix b/pkgs/tools/networking/ssmtp/default.nix
> @@ -10,6 +10,8 @@ stdenv.mkDerivation {
>      sha256 = "0dps8s87ag4g3jr6dk88hs9zl46h3790marc5c2qw7l71k4pvhr2";
>    };
>  
> +  patches = [ ./ssmtp_support_AuthPassFile_parameter.patch ];

Make sense. I just added myself. I will also try to upstream this patch to Debian.
