From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmw-tes3mp: 0.7.0-alpha -> 2019-06-09
Date: Thu, 18 Jul 2019 11:03:33 +0000
Message-ID: <64587.rc304858269@nixpkgs.nixlore.dev>
In-Reply-To: <64587.patch.f2e47a23547e@nixpkgs.nixlore.dev>
References: <64587@nixpkgs.nixlore.dev> <64587.patch.f2e47a23547e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64587#discussion_r304858269
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openmw/tes3mp.nix b/pkgs/games/openmw/tes3mp.nix
> @@ -1,102 +1,72 @@
> [...]
> -  CallFF = fetchFromGitHub {
> -    owner = "Koncord";
> -    repo = "CallFF";
> -    rev = "da94b59ffe95d45bf98b9264e3d1279c9f6ebb6b";
> -    sha256 = "10wgiqmknh0av968c6r74n5n2izxsx8qawfrab57kkmj9h0zp0pm";
> -  };
> -  CrabNet = fetchFromGitHub {
> +  compatHash = "292536439eeda58becdb7e441fe2e61ebb74529e";

Let's mention specifically `TES3MP_STABLE_VERSION_FILE` here in comments for clarity.
