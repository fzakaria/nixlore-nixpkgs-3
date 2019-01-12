From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-rebuild: allow to override builders
Date: Sat, 12 Jan 2019 15:52:56 +0000
Message-ID: <53801.rc247316850@nixpkgs.nixlore.dev>
In-Reply-To: <53801.patch.9f827d66f582@nixpkgs.nixlore.dev>
References: <53801@nixpkgs.nixlore.dev> <53801.patch.9f827d66f582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53801#discussion_r247316850
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/man-nixos-rebuild.xml b/nixos/doc/manual/man-nixos-rebuild.xml
> @@ -315,6 +319,27 @@ $ ./result/bin/run-*-vm
> [...]
> +   <varlistentry>
> +     <term>
> +       <option>--builders</option>
> +       <replaceable>builder-spec</replaceable>
> +     </term>
> +     <listitem>
> +       <para>
> +         Allow to specify remote builders ad-hoc for building the new system.

```suggestion
         Allow ad-hoc remote builders for building the new system.
```
