From: "zupo" <zupo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools: Add `buildNixShellImage`
Date: Fri, 31 Jan 2020 19:09:02 +0000
Message-ID: <78967.rc373638385@nixpkgs.nixlore.dev>
In-Reply-To: <78967.patch.1d8ecd8c6925@nixpkgs.nixlore.dev>
References: <78967@nixpkgs.nixlore.dev> <78967.patch.1d8ecd8c6925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78967#discussion_r373638385
X-GitHub-Login: zupo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/images/dockertools.xml b/doc/builders/images/dockertools.xml
> @@ -475,4 +475,123 @@ buildImage {
>     Creating base files like <literal>/etc/passwd</literal> or <literal>/etc/login.defs</literal> is necessary for shadow-utils to manipulate users and groups.
>    </para>
>   </section>
> + <section xml:id="ssec-pkgs-dockerTools-buildNixShellImage">
> +  <title>buildNixShellImage</title>
> +
> +  <para>
> +    Create a Docker image that sets up the an environment to build a derivation, similar to a <command>nix-shell</command> environment.

```suggestion
    Create a Docker image that sets up the environment to build a derivation, similar to a <command>nix-shell</command> environment.
```
