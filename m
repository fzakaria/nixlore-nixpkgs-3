From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/polkit: remove root from adminIdentities
Date: Tue, 10 Dec 2019 00:08:58 +0000
Message-ID: <75343.rc355753469@nixpkgs.nixlore.dev>
In-Reply-To: <75343.rc355602201@nixpkgs.nixlore.dev>
References: <75343@nixpkgs.nixlore.dev> <75343.rc355602201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75343#discussion_r355753469
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2003.xml b/nixos/doc/manual/release-notes/rl-2003.xml
> @@ -225,6 +225,13 @@
>       The fourStore and fourStoreEndpoint modules have been removed.
>      </para>
>     </listitem>
> +   <listitem>
> +    <para>
> +     Polkit no longer has the user of uid 0 (root) as an admin identity.
> +     We now follow the upstream default of only having every member of the wheel
> +     group admin privileged. Before it was root and members of wheel.

Thanks, will add this.
