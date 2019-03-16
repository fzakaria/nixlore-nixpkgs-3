From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix: write manual section
Date: Sat, 16 Mar 2019 12:27:30 +0000
Message-ID: <57699.rc266199587@nixpkgs.nixlore.dev>
In-Reply-To: <57699.rc266026220@nixpkgs.nixlore.dev>
References: <57699@nixpkgs.nixlore.dev> <57699.rc266026220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57699#discussion_r266199587
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/matrix.xml b/nixos/doc/manual/configuration/matrix.xml
> @@ -0,0 +1,183 @@
> [...]
> +   Note that the registration secret ends up in the nix store and therefore is world-readable
> +   by any user on your machine, so it makes sense to only temporarily activate the
> +   <option>registration_shared_secret</option> option until a better solution for NixOS is in place.
> +  </para>
> + </section>
> +
> + <section xml:id="module-services-matrix-riot-web">
> +  <title>Riot Web Client</title>

Thought it would be fine if I don't do that in the example, but people might get clever ideas like “404, redirect or whatever I want? I could put riot here!“, so I added an additional paragraph to the Riot section on that matter.
