From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release-notes: mention restricted SysRq key combinations
Date: Sat, 31 Aug 2019 16:57:48 +0000
Message-ID: <67840.rc319730322@nixpkgs.nixlore.dev>
In-Reply-To: <67840.patch.c48170ac027a@nixpkgs.nixlore.dev>
References: <67840@nixpkgs.nixlore.dev> <67840.patch.c48170ac027a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67840#discussion_r319730322
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1909.xml b/nixos/doc/manual/release-notes/rl-1909.xml
> @@ -547,8 +547,8 @@
> [...]
>      </itemizedlist>
> -
> -     This also configures the kernel to pass coredumps to <literal>systemd-coredump</literal>.
> +     This also configures the kernel to pass coredumps to <literal>systemd-coredump</literal>,
> +     and restricts the SysRq key combinations to the sync command only.
>       These sysctl snippets can be found in <literal>/etc/sysctl.d/50-*.conf</literal>,
>       and overridden via <link linkend="opt-boot.kernel.sysctl">boot.kernel.sysctl</link>
>       (which will place the parameters in <literal>/etc/sysctl.d/60-nixos.conf</literal>).

Maybe we could also explain here how to get the old setting back.  Like the "to stick to the old behavior ... set boot.kernel.sysctl..." sentence right below.
