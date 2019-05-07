From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/stdenv: put note about remote builds with breakpointHook into a <note>
Date: Tue, 07 May 2019 07:37:35 +0000
Message-ID: <61049.rc281506019@nixpkgs.nixlore.dev>
In-Reply-To: <61049.rc281264687@nixpkgs.nixlore.dev>
References: <61049@nixpkgs.nixlore.dev> <61049.rc281264687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61049#discussion_r281506019
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv.xml b/doc/stdenv.xml
> @@ -2657,6 +2657,14 @@ addEnvHooks "$hostOffset" myBashFunction
>         When a build failure happens there will be an instruction printed that
>         shows how to attach with <literal>cntr</literal> to the build sandbox.
>        </para>
> +      <para>
> +       <emphasis>Note:</emphasis> this won't work with remote builds as the

Admittedly I didn't know about this, thanks!
