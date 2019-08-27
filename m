From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wev: init at 2019-08-11
Date: Tue, 27 Aug 2019 14:12:23 +0000
Message-ID: <67460.rc318104400@nixpkgs.nixlore.dev>
In-Reply-To: <67460.rc317414587@nixpkgs.nixlore.dev>
References: <67460@nixpkgs.nixlore.dev> <67460.rc317414587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67460#discussion_r318104400
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/wev/default.nix b/pkgs/tools/misc/wev/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +, wayland, wayland-protocols, libxkbcommon
> +}:
> +
> +let
> +  version = "2019-08-11";
> +  commit = "47d17393473be152cf601272faf5704fff1c3f92";
> +in stdenv.mkDerivation {
> +  pname = "wev-unstable";

@primeos yes, that's why I have been confused about it. But we have a rule - it's in the manual like you used it :)
