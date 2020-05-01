From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/acme: update documentation
Date: Fri, 01 May 2020 17:08:39 +0000
Message-ID: <86347.rc418637014@nixpkgs.nixlore.dev>
In-Reply-To: <86347.rc417897237@nixpkgs.nixlore.dev>
References: <86347@nixpkgs.nixlore.dev> <86347.rc417897237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86347#discussion_r418637014
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.xml b/nixos/modules/security/acme.xml
> @@ -10,88 +10,238 @@
> [...]
> +
> +  <para>
> +   The <filename>dnskeys.conf</filename> and <filename>certs.secret</filename>
> +   must be kept secure and thus you should not keep their contents in your
> +   Nix config. Instead, generate them one time with these commands:
> +  </para>
> +
> +<programlisting>

`/var/secrets` is a personal preference, I'll change it to `/var/lib/secrets` :+1:
