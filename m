From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rl-1909: brief package version changes
Date: Wed, 09 Oct 2019 17:48:49 +0000
Message-ID: <70873.rc333147817@nixpkgs.nixlore.dev>
In-Reply-To: <70873.patch.f853bb436987@nixpkgs.nixlore.dev>
References: <70873@nixpkgs.nixlore.dev> <70873.patch.f853bb436987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70873#discussion_r333147817
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1909.xml b/nixos/doc/manual/release-notes/rl-1909.xml
> @@ -23,6 +23,26 @@
> [...]
> +     Nix has been updated to 2.3; see its
> +     <link xlink:href="https://nixos.org/nix/manual/#ssec-relnotes-2.3">release
> +     notes</link>.
> +    </para>
> +   </listitem>
> +   <listitem>
> +    <para>Core version changes:</para>
> +    <para>systemd: 239 -> 243</para>

```suggestion
    <para>systemd: 239 -&gt; 243</para>
```
