From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] iputils: 20151218 -> 20161105
Date: Tue, 21 Feb 2017 22:20:42 +0000
Message-ID: <22822.rc102333814@nixpkgs.nixlore.dev>
In-Reply-To: <22822.patch.45719174c3a8@nixpkgs.nixlore.dev>
References: <22822@nixpkgs.nixlore.dev> <22822.patch.45719174c3a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22822#discussion_r102333814
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1703.xml b/nixos/doc/manual/release-notes/rl-1703.xml
> @@ -217,6 +217,18 @@ following incompatible changes:</para>
> [...]
> +    these tools were integrated respectively into ping and traceroute. To
> +    enforce an address family the new flags <literal>-4</literal> and
> +    <literal>-6</literal> have been added. One notable incompabtibility is that
> +    specifying an interface (for link-local ipv6 for instance) is no longer done
> +    with the <literal>-I</literal> flag, but by encoding the interface into the
> +    address (<literal>ping fe80::1%eth0</literal>).
> +    </para>
> +  </listitem>

Can somebody proof-read this?
