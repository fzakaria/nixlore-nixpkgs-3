From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hovercraft: 2.0 -> 2.6
Date: Sat, 10 Nov 2018 21:52:56 +0000
Message-ID: <49841.rc232467221@nixpkgs.nixlore.dev>
In-Reply-To: <49841.rc232463359@nixpkgs.nixlore.dev>
References: <49841@nixpkgs.nixlore.dev> <49841.rc232463359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49841#discussion_r232467221
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/hovercraft/default.nix b/pkgs/applications/misc/hovercraft/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +}:
> +
> +buildPythonApplication rec {
> +  pname = "hovercraft";
> +  version = "2.6";
> +  disabled = ! isPy3k;
> +
> +  src = fetchFromGitHub {

exactly, i was using pypi before
