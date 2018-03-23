From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Prosody 0.10.0
Date: Fri, 23 Mar 2018 00:34:15 +0000
Message-ID: <32960.rc176612352@nixpkgs.nixlore.dev>
In-Reply-To: <32960.patch.0a80f2c0f428@nixpkgs.nixlore.dev>
References: <32960@nixpkgs.nixlore.dev> <32960.patch.0a80f2c0f428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32960#discussion_r176612352
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1803.xml b/nixos/doc/manual/release-notes/rl-1803.xml
> @@ -347,6 +347,11 @@ following incompatible changes:</para>
>      <para>
>        The better-performing <literal>libevent</literal> backend is now enabled by default.
>      </para>
> +
> +    <para>
> +      <literal>withCommunityModules</literal> now passes through the modules to <option>services.prosody.extraModules</option>.

Just simplified my config with this. :heart:
