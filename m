From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] theia-ide: init at 1.78.100
Date: Tue, 17 Nov 2026 08:51:17 +0000
Message-ID: <561191.rc4597271515@nixpkgs.nixlore.dev>
In-Reply-To: <561191.rc4567387097@nixpkgs.nixlore.dev>
References: <561191@nixpkgs.nixlore.dev> <561191.rc4567387097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561191#discussion_r4597271515
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261117085117.Jz3WQtnIQKbBxrN10ISRmh560vR5rml4NZD50NcMOnM@z>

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

Seems like they added a tag between when I did the 1.77.0 bump and now. Changed to follow that.
