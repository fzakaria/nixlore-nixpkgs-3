From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] theia-ide: init at 1.78.100
Date: Fri, 13 Nov 2026 18:58:42 +0000
Message-ID: <561191.rc4567387097@nixpkgs.nixlore.dev>
In-Reply-To: <561191.patch.ecce1d4ff009@nixpkgs.nixlore.dev>
References: <561191@nixpkgs.nixlore.dev> <561191.patch.ecce1d4ff009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561191#discussion_r4567387097
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261113185842.ruP0TEY-V9cWOhCcInQE28ctuuAwLeTf7tBaKSDtBYc@z>

> diff --git a/pkgs/by-name/th/theia-ide/package.nix b/pkgs/by-name/th/theia-ide/package.nix
> @@ -0,0 +1,240 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "theia-ide";
> +  version = "1.77.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "eclipse-theia";
> +    repo = "theia-ide";
> +    rev = "93b8b1375b27e2455816993a8b3c3c0718bc960f";

Can you talk to upstream, so that they tag all there releases?
