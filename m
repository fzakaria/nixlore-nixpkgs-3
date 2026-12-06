From: "EpicEric" <EpicEric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nightcap: init at 0.7.0
Date: Sun, 06 Dec 2026 13:08:21 +0000
Message-ID: <595036.rc4816889475@nixpkgs.nixlore.dev>
In-Reply-To: <595036.patch.964973d81b01@nixpkgs.nixlore.dev>
References: <595036@nixpkgs.nixlore.dev> <595036.patch.964973d81b01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595036#discussion_r4816889475
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261206130821.GcnUMVhUJTiLQl5MK9bF5gLoHAXEMxJb-fU7ouXZNBU@z>

> diff --git a/pkgs/by-name/ni/nightcap/package.nix b/pkgs/by-name/ni/nightcap/package.nix
> @@ -0,0 +1,120 @@
> [...]
> +}:
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "nightcap";
> +  version = "0.6.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "CoderDayton";
> +    repo = "${finalAttrs.pname}";

`repo = "nightcap";`
