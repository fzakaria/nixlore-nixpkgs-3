From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/systemd: install sysctl snippets
Date: Sun, 18 Aug 2019 01:06:17 +0000
Message-ID: <66482.rc314964689@nixpkgs.nixlore.dev>
In-Reply-To: <66482.patch.bafc25691596@nixpkgs.nixlore.dev>
References: <66482@nixpkgs.nixlore.dev> <66482.patch.bafc25691596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66482#discussion_r314964689
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1909.xml b/nixos/doc/manual/release-notes/rl-1909.xml
> @@ -424,6 +424,37 @@
> [...]
> +       These sysctl snippets can be found in <literal>/etc/sysctl.d/50-*.conf</literal>,
> +       and overridden via <link linkend="opt-boot.kernel.sysctl">boot.kernel.sysctl</link>
> +       (which will place the parameters in <literal>/etc/sysctl.d/60-nixos.conf</literal>).
> +     </para>
> +   </listitem>
> +   <listitem>
> +    <para>
> +      The <literal>systemd.coredump</literal> module has been merged into the systemd module.

I don't think the code changes need to be in the release notes, any information that would be important for end users.
