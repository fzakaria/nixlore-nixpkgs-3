From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] domoticz: 2026.4 -> 2027.1
Date: Sat, 02 Jan 2027 13:50:37 +0000
Message-ID: <610385.rc5122659362@nixpkgs.nixlore.dev>
In-Reply-To: <610385.r6590316642@nixpkgs.nixlore.dev>
References: <610385@nixpkgs.nixlore.dev> <610385.r6590316642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610385#discussion_r5122659362
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270102135037.VZ6donQC6aV08q5LgBjG9gaukacW2I3y3dC-fFHJ_ww@z>

> diff --git a/pkgs/by-name/do/domoticz/package.nix b/pkgs/by-name/do/domoticz/package.nix
> @@ -77,7 +77,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>      mkdir -p $out/bin
>      cp domoticz $out/bin
> -    wrapProgram $out/bin/domoticz --set LD_LIBRARY_PATH ${python3}/lib;
> +    wrapProgram $out/bin/domoticz --set LD_LIBRARY_PATH ${python315}/lib;

See above re other possible ways to specify this.
