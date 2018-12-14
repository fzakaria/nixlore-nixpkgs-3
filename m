From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arduino-mk: init at 1.6.0
Date: Fri, 14 Dec 2018 21:12:13 +0000
Message-ID: <52112.rc241892731@nixpkgs.nixlore.dev>
In-Reply-To: <52112@nixpkgs.nixlore.dev>
References: <52112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52112#discussion_r241892731
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -42,6 +42,7 @@ mapAliases ({
>    aircrackng = aircrack-ng; # added 2016-01-14
>    ammonite-repl = ammonite; # added 2017-05-02
>    arduino_core = arduino-core;  # added 2015-02-04
> +  arduino_mk = arduino-mk;  # added 2018-12-14

probably shouldn't have this -- this aliases file is just for backwards compatibility.
