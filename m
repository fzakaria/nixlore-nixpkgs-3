From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/steam: init
Date: Sun, 12 Jul 2020 18:27:41 +0000
Message-ID: <86480.rc453348156@nixpkgs.nixlore.dev>
In-Reply-To: <86480.patch.2d63269e0d2d@nixpkgs.nixlore.dev>
References: <86480@nixpkgs.nixlore.dev> <86480.patch.2d63269e0d2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86480#discussion_r453348156
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
> @@ -124,6 +124,11 @@ systemd.services.mysql.serviceConfig.ReadWritePaths = [ "/var/data" ];
>       <varname>services.postfix.sslCACert</varname> was replaced by <varname>services.postfix.tlsTrustedAuthorities</varname> which now defaults to system certifcate authorities.
>      </para>
>     </listitem>
> +   <listitem>
> +    <para>
> +     The various documented workarounds to use steam have been converted to using a module. <varname>programs.steam.enable</varname> enables steam and the workarrounds, <varname>programs.steam.hardware</varname> enables hardware-/controller-support.

```suggestion
     The various documented workarounds to use steam have been converted to using a module. <varname>programs.steam.enable</varname> enables steam and the workarounds, <varname>programs.steam.hardware</varname> enables hardware controller support.
```
