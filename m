From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Ntp default restrictions
Date: Tue, 20 Nov 2018 16:11:11 +0000
Message-ID: <50762.rc235067556@nixpkgs.nixlore.dev>
In-Reply-To: <50762.patch.7b8b53938bd2@nixpkgs.nixlore.dev>
References: <50762@nixpkgs.nixlore.dev> <50762.patch.7b8b53938bd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50762#discussion_r235067556
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1903.xml b/nixos/doc/manual/release-notes/rl-1903.xml
> @@ -109,6 +109,15 @@
>        without Syncthing resetting the permission on every start.
>      </para>
>     </listitem>
> +   <listitem>
> +    <para>
> +      The <literal>ntp</literal> module now has sane default restrictions.
> +      If you're relying on it being wide-open, you can set

```
      If you're relying on previous defaults, you can set restore the old behavior
      using...
```
