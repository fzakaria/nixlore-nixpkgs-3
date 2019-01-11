From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-rebuild: allow to override builders
Date: Fri, 11 Jan 2019 11:11:46 +0000
Message-ID: <53801.rc247080216@nixpkgs.nixlore.dev>
In-Reply-To: <53801.patch.9f827d66f582@nixpkgs.nixlore.dev>
References: <53801@nixpkgs.nixlore.dev> <53801.patch.9f827d66f582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53801#discussion_r247080216
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/man-nixos-rebuild.xml b/nixos/doc/manual/man-nixos-rebuild.xml
> @@ -315,6 +319,27 @@ $ ./result/bin/run-*-vm
> [...]
> +     <listitem>
> +       <para>
> +         Allow to specify remote builders ad-hoc for building the new system.
> +         This requires user executing <command>nixos-rebuild</command> (usually
> +         root) to be configured as trusted user in nix daemon. This can be
> +         achived by using the <literal>nix.trustedUsers</literal> nixos option.
> +         Examples values for that option are described in the
> +         <literal>Remote builds chapter<literal> in the Nix manual,

@grahamc can you help me out with converting this to a cross-reference here?
