From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdf2htmlEX: init at 0.14.6
Date: Mon, 06 Feb 2017 02:31:12 +0000
Message-ID: <22480.rc99510074@nixpkgs.nixlore.dev>
In-Reply-To: <22480.patch.992dc1a1609a@nixpkgs.nixlore.dev>
References: <22480@nixpkgs.nixlore.dev> <22480.patch.992dc1a1609a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22480#discussion_r99510074
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/pdf2htmlEX/default.nix b/pkgs/tools/typesetting/pdf2htmlEX/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  name = "pdf2htmlEX-0.14.6";
> +
> +  src = fetchFromGitHub {
> +    repo   = "pdf2htmlEX";
> +    owner  = "coolwanglu";
> +    rev    = "a296d3babc529ca2165fe267dd29ec67a2af8aae";

Consider `rev = v0.14.6` instead.
