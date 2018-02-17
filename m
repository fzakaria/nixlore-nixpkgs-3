From: "bignaux" <bignaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] caprice32 : init at unstable-2018-02-10
Date: Sat, 17 Feb 2018 17:41:16 +0000
Message-ID: <35008.rc168927895@nixpkgs.nixlore.dev>
In-Reply-To: <35008.patch.95ef2ccb7f10@nixpkgs.nixlore.dev>
References: <35008@nixpkgs.nixlore.dev> <35008.patch.95ef2ccb7f10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35008#discussion_r168927895
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/caprice32/default.nix b/pkgs/misc/emulators/caprice32/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  repo = "caprice32";
> +  version = "unstable-2018-02-10";
> +  rev = "53de69543300f81af85df32cbd21bb5c68cab61e";
> +  name = "${repo}-${version}";
> +
> +  src = fetchFromGitHub {
> +    inherit rev repo;

'cause i like this, it could be implicit rules.
