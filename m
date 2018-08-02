From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphite: 1.0.2 -> 1.1.3 & moved dependencies to python-modules
Date: Thu, 02 Aug 2018 13:42:47 +0000
Message-ID: <44276.rc207229913@nixpkgs.nixlore.dev>
In-Reply-To: <44276.patch.f4e759b066d1@nixpkgs.nixlore.dev>
References: <44276@nixpkgs.nixlore.dev> <44276.patch.f4e759b066d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44276#discussion_r207229913
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/whisper/default.nix b/pkgs/development/python-modules/whisper/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +
> +  propagatedBuildInputs = [ six ];
> +
> +  meta = {
> +    homepage = http://graphite.wikidot.com/;
> +    description = "Fixed size round-robin style database";
> +    maintainers = with stdenv.lib.maintainers; [ rickynils offline basvandijk ];
> +  };

`license`
