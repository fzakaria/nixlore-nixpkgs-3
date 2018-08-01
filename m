From: "mnacamura" <mnacamura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: default `nix.useSandbox` to `true`.
Date: Wed, 01 Aug 2018 18:25:45 +0000
Message-ID: <44190.rc206984372@nixpkgs.nixlore.dev>
In-Reply-To: <44190.rc206978260@nixpkgs.nixlore.dev>
References: <44190@nixpkgs.nixlore.dev> <44190.rc206978260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44190#discussion_r206984372
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1809.xml b/nixos/doc/manual/release-notes/rl-1809.xml
> @@ -370,7 +370,9 @@ inherit (pkgs.nixos {
>        <varname>s6-dns</varname>, <varname>s6-networking</varname>,
>        <varname>s6-linux-utils</varname> and <varname>s6-portable-utils</varname> respectively.
>      </para>
> -   </listitem>
> +  </listitem>
> +  <listitem>
> +    <para>The module option <option>nix.useSandbox</option> is now defaulted to <literal>true</literal>.

Thanks!
