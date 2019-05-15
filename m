From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] systemd: 239 -> 242
Date: Wed, 15 May 2019 14:09:07 +0000
Message-ID: <61321.rc284274781@nixpkgs.nixlore.dev>
In-Reply-To: <61321.patch.9077623324d9@nixpkgs.nixlore.dev>
References: <61321@nixpkgs.nixlore.dev> <61321.patch.9077623324d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61321#discussion_r284274781
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1909.xml b/nixos/doc/manual/release-notes/rl-1909.xml
> @@ -153,7 +163,21 @@
> [...]
> +      service is no longer using <literal>DynamicUser=yes</literal>. In order for the
> +      upgrade to work we rely on an activation script to move the state from the old
> +      to the new directory. The older directory (prior <literal>19.09</literal>) was
> +      <literal>/var/lib/private/systemd/timesync</literal>.
> +    </para>
> +    <para>
> +      As long as the <literal>system.config.stateVersion</literal> is below
> +      <literal>19.09</literal> we will migrate the state folder to it's proper location

```suggestion
      <literal>19.09</literal> the state folder will be migrated to its proper location
```
