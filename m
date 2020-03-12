From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/graphite: delete.
Date: Thu, 12 Mar 2020 04:41:48 +0000
Message-ID: <82371.rc391398133@nixpkgs.nixlore.dev>
In-Reply-To: <82371.rc391397440@nixpkgs.nixlore.dev>
References: <82371@nixpkgs.nixlore.dev> <82371.rc391397440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82371#discussion_r391398133
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -168,6 +170,7 @@ mapAliases ({
>    google-gflags = gflags; # added 2019-07-25
>    googleAuthenticator = google-authenticator; # added 2016-10-16
>    grantlee5 = libsForQt5.grantlee;  # added 2015-12-19
> +  graphite-web = throw "removed, unmaintained in nixpkgs"; # added 2020-03-11

Oops, yes, that would be better :) Fixed.
