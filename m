From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydra: 2020-02-06 -> 2020-03-{24,27}
Date: Sat, 28 Mar 2020 22:24:49 +0000
Message-ID: <83600.rc399716872@nixpkgs.nixlore.dev>
In-Reply-To: <83600.patch.bd5324c4fcb9@nixpkgs.nixlore.dev>
References: <83600@nixpkgs.nixlore.dev> <83600.patch.bd5324c4fcb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83600#discussion_r399716872
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2003.xml b/nixos/doc/manual/release-notes/rl-2003.xml
> @@ -697,6 +697,66 @@ auth required pam_succeed_if.so uid >= 1000 quiet
> [...]
> +        either <package>hydra-unstable</package> (latest <literal>master</literal> compiled
> +        against <package>nixUnstable</package>) and <package>hydra-flakes</package> (latest
> +        version with flake-support).
> +        <warning>
> +         <para>
> +          If your <link linkend="opt-system.stateVersion">stateVersion</link> is set to
> +          <literal>20.03</literal> or greater, <package>hydra-unstable</package> will be used
> +          automatically! This will break your setup if you didn't to the migration.

```suggestion
          automatically! This will break your setup if you didn't run the migration.
```
