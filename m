From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/acme: update documentation
Date: Fri, 01 May 2020 23:00:34 +0000
Message-ID: <86347.rc418771947@nixpkgs.nixlore.dev>
In-Reply-To: <86347.rc418699544@nixpkgs.nixlore.dev>
References: <86347@nixpkgs.nixlore.dev> <86347.rc418699544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86347#discussion_r418771947
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.xml b/nixos/modules/security/acme.xml
> @@ -6,92 +6,249 @@
> [...]
> +   Alternatively, you can use a different ACME server by changing the
> +   <literal><xref linkend="opt-security.acme.server" /></literal> option
> +   to a provider of your choosing, or just change the server for one cert with
> +   <literal><xref linkend="opt-security.acme.certs._name_.server" /></literal>.
> +  </para>
> +
> +  <para>
> +   You will need an HTTP server or DNS server for verification. For HTTP,

Well, the verification is more of a process so a proper noun rather than a concrete noun, personally I think it reads more naturally the way it is.
