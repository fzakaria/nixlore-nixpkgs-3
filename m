From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd|filesystems: mount and evacuate /sys/fs/pstore using systemd-pstore
Date: Wed, 16 Dec 2020 22:27:43 +0000
Message-ID: <85073.rc544668391@nixpkgs.nixlore.dev>
In-Reply-To: <85073.r554135873@nixpkgs.nixlore.dev>
References: <85073@nixpkgs.nixlore.dev> <85073.r554135873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85073#discussion_r544668391
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2103.xml b/nixos/doc/manual/release-notes/rl-2103.xml
> @@ -355,6 +355,11 @@
>       you can switch back to the old behaviour by setting
>       <xref linkend="opt-systemd.enableUnifiedCgroupHierarchy"/> = <literal>false</literal>;
>       and rebooting.
> +   </listitem>

There's a `</para>` missing before.
