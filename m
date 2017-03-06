From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [RFC] Add lifecycle stages to nixpkgs
Date: Mon, 06 Mar 2017 15:22:32 +0000
Message-ID: <22096.rc104438190@nixpkgs.nixlore.dev>
In-Reply-To: <22096.patch.c332e15373c2@nixpkgs.nixlore.dev>
References: <22096@nixpkgs.nixlore.dev> <22096.patch.c332e15373c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22096#discussion_r104438190
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/releases.xml b/nixos/doc/manual/development/releases.xml
> @@ -188,6 +188,22 @@
> [...]
> +        <para>
> +          Mark the old stable as <literal>deprecated</literal> or <literal>unsupported</literal> by running
> +          <literal>echo 'deprecated' &gt; .version-unsupported-state</literal>
> +          in the root of the git repository.
> +        </para>
> +        <para>
> +          Wether or not the old stable should be marked deprecated or unsupported depends on
> +          which commitments the security team is willing to make.

👍
