From: "p-alik" <p-alik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ionosctl: init at 6.10.5
Date: Fri, 25 Jul 2025 06:00:02 +0000
Message-ID: <428115.rc2230223236@nixpkgs.nixlore.dev>
In-Reply-To: <428115.rc2229862730@nixpkgs.nixlore.dev>
References: <428115@nixpkgs.nixlore.dev> <428115.rc2229862730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428115#discussion_r2230223236
X-GitHub-Login: p-alik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250725060002.fhsuzQa0mLKQvBe5oxlAIeksrANoVZt5qfovQVo7P3U@z>

> diff --git a/pkgs/by-name/io/ionosctl/package.nix b/pkgs/by-name/io/ionosctl/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +buildGoModule rec {
> +  pname = "ionosctl";
> +  version = "6.9.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "ionos-cloud";
> +    repo = "ionosctl";
> +    rev = "v${version}";

done in e98e34f7608fb5f461996b097d9dd4a37bd8fddd
