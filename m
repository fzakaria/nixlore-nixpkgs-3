From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Init docker registry service and package
Date: Sun, 09 Oct 2016 19:28:44 +0000
Message-ID: <19381.rc82529568@nixpkgs.nixlore.dev>
In-Reply-To: <19381.patch.340659a65634@nixpkgs.nixlore.dev>
References: <19381@nixpkgs.nixlore.dev> <19381.patch.340659a65634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19381#discussion_r82529568
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/docker-distribution/default.nix b/pkgs/applications/virtualization/docker-distribution/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    owner = "docker";
> +    repo = "distribution";
> +    inherit rev;
> +    sha256 = "08nxcsl9bc3k9gav2mkqccm5byrlfcgy6qaqaywiyza0b0cn4kdc";
> +  };
> +
> +  meta = with stdenv.lib; {
> +    description = "The Docker toolset to pack, ship, store, and deliver content.";

Nit: trailing punctuation.
