From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] GCE OSLogin module: init
Date: Thu, 06 Dec 2018 15:51:16 +0000
Message-ID: <51566.rc239505086@nixpkgs.nixlore.dev>
In-Reply-To: <51566.patch.3539f3875a8f@nixpkgs.nixlore.dev>
References: <51566@nixpkgs.nixlore.dev> <51566.patch.3539f3875a8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51566#discussion_r239505086
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1903.xml b/nixos/doc/manual/release-notes/rl-1903.xml
> @@ -245,6 +245,66 @@
> [...]
> +   <para>
> +     The <literal>nscd</literal> now disables all caching of
> +     <literal>passwd</literal> and <literal>group</literal> databases by
> +     default. This was interferring with the correct functioning of the
> +     <literal>libnss_systemd.so</literal> module which is used by
> +     <literal>systemd</literal> to manage uids and usernames in the presence
> +     of <literal>DynamicUser=</literal> in systemd services.
> +     The was already the default behaviour in presence of

```suggestion
     This was already the default behaviour in presence of
```
