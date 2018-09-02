From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/kubernetes: Module refactor
Date: Sun, 02 Sep 2018 19:53:55 +0000
Message-ID: <45670.rc214551223@nixpkgs.nixlore.dev>
In-Reply-To: <45670.patch.8d62d7972f9c@nixpkgs.nixlore.dev>
References: <45670@nixpkgs.nixlore.dev> <45670.patch.8d62d7972f9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45670#discussion_r214551223
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/kubernetes.xml b/nixos/doc/manual/configuration/kubernetes.xml
> @@ -0,0 +1,127 @@
> [...]
> +   secrets directory and restart the certmgr service. As requested
> +   certificates are issued, the script will restart kubernetes cluster
> +   components as needed for them to pick up new keypairs.
> + </para>
> +
> + <note>
> +  <para>
> +   Multi-master (HA) clusters are not supported by the easyCerts module.

Ah, here is the warning. Thanks. :)
