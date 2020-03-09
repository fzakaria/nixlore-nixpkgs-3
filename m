From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/networkd: update configuration options
Date: Mon, 09 Mar 2020 00:05:57 +0000
Message-ID: <82026.rc389421179@nixpkgs.nixlore.dev>
In-Reply-To: <82026.patch.819e8bb35f4a@nixpkgs.nixlore.dev>
References: <82026@nixpkgs.nixlore.dev> <82026.patch.819e8bb35f4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82026#discussion_r389421179
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
> @@ -72,6 +72,16 @@
>  }</programlisting>
>      </para>
>     </listitem>
> +   <listitem>
> +     <para>
> +       The <literal>systemd-networkd</literal> option
> +       <literal>systemd.network.networks.&lt;name&gt;.dhcp.CriticalConnection</literal>
> +       has been removed following upstream systemds deprecation of the same. It is recommended to use

```suggestion
       has been removed following upstream systemd's deprecation of the same. It is recommended to use
```
