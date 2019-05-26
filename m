From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tengine: 2.2.3 -> 2.3.0
Date: Sun, 26 May 2019 21:23:40 +0000
Message-ID: <61907.rc287615033@nixpkgs.nixlore.dev>
In-Reply-To: <61907.rc287614498@nixpkgs.nixlore.dev>
References: <61907@nixpkgs.nixlore.dev> <61907.rc287614498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61907#discussion_r287615033
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/tengine/default.nix b/pkgs/servers/http/tengine/default.nix
> @@ -54,15 +60,30 @@ stdenv.mkDerivation rec {
>      "--without-mail_pop3_module"
>      "--without-mail_imap_module"
>      "--without-mail_smtp_module"
> -  ] ++ optional withIPv6 [
> -    "--with-ipv6"

yes, ipv6 by default
