From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release-notes: mention restricted SysRq key combinations
Date: Sun, 01 Sep 2019 01:47:27 +0000
Message-ID: <67840.rc319740930@nixpkgs.nixlore.dev>
In-Reply-To: <67840.patch.c48170ac027a@nixpkgs.nixlore.dev>
References: <67840@nixpkgs.nixlore.dev> <67840.patch.c48170ac027a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67840#discussion_r319740930
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1909.xml b/nixos/doc/manual/release-notes/rl-1909.xml
> @@ -547,8 +547,8 @@
>        </para>
>       </listitem>
>      </itemizedlist>
> -
> -     This also configures the kernel to pass coredumps to <literal>systemd-coredump</literal>.
> +     This also configures the kernel to pass coredumps to <literal>systemd-coredump</literal>,
> +     and restricts the SysRq key combinations to the sync command only.

by looking at https://www.kernel.org/doc/html/latest/admin-guide/sysrq.html I could see the other sysrg functions which weren't `enable sync command` so I knew which one's were disabled.
