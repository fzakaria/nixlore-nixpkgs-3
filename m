From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/systemd: install sysctl snippets
Date: Sun, 18 Aug 2019 01:01:43 +0000
Message-ID: <66482.rc314964636@nixpkgs.nixlore.dev>
In-Reply-To: <66482.patch.bafc25691596@nixpkgs.nixlore.dev>
References: <66482@nixpkgs.nixlore.dev> <66482.patch.bafc25691596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66482#discussion_r314964636
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1909.xml b/nixos/doc/manual/release-notes/rl-1909.xml
> @@ -424,6 +424,37 @@
>       installer after creating <literal>/var/lib/nextcloud</literal>.
>      </para>
>     </listitem>
> +   <listitem>
> +    <para>
> +      The <literal>/etc/sysctl.d/nixos.conf</literal> file containing all the options set via
> +      <link linkend="opt-boot.kernel.sysctl">boot.kernel.sysctl</link> was moved to
> +      <literal>/etc/sysctl.d/60-nixos.conf</literal>, as <literal>sysctl.d(5)</literal>

```suggestion
      <literal>/etc/sysctl.d/60-nixos.conf</literal>, as  <citerefentry><refentrytitle>sysctl.d</refentrytitle<manvolnum>5</manvolnum></citerefentry>
```
