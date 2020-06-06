From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sway-contrib: init with grimshot and inactive-windows-transparency
Date: Sat, 06 Jun 2020 13:15:18 +0000
Message-ID: <88577.rc436268286@nixpkgs.nixlore.dev>
In-Reply-To: <88577.rc436124722@nixpkgs.nixlore.dev>
References: <88577@nixpkgs.nixlore.dev> <88577.rc436124722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88577#discussion_r436268286
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -178,6 +178,7 @@ mapAliases ({
>    google-gflags = gflags; # added 2019-07-25
>    googleAuthenticator = google-authenticator; # added 2016-10-16
>    grantlee5 = libsForQt5.grantlee;  # added 2015-12-19
> +  grimshot = sway-contrib.grimshot; # added 2020-05-18

Maybe not expose it in that case.
