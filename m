From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Replace simp-le with lego and support DNS-01 challenge
Date: Sun, 09 Feb 2020 16:04:20 +0000
Message-ID: <77578.rc376795039@nixpkgs.nixlore.dev>
In-Reply-To: <77578.patch.d8e697b4fcfd@nixpkgs.nixlore.dev>
References: <77578@nixpkgs.nixlore.dev> <77578.patch.d8e697b4fcfd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77578#discussion_r376795039
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2003.xml b/nixos/doc/manual/release-notes/rl-2003.xml
> @@ -441,6 +441,22 @@ users.users.me =
> [...]
> +     <link linkend="opt-security.acme.acceptTerms">security.acme.acceptTerms</link>,
> +     <link linkend="opt-security.acme.certs">security.acme.certs.&lt;name&gt;.dnsProvider</link>,
> +     <link linkend="opt-security.acme.certs">security.acme.certs.&lt;name&gt;.credentialsFile</link>,
> +     <link linkend="opt-security.acme.certs">security.acme.certs.&lt;name&gt;.dnsPropagationCheck</link>.
> +     As well as this, the options <literal>security.acme.acceptTerms</literal> and either
> +     <literal>security.acme.email</literal> or <literal>security.acme.certs.&lt;name&gt;.email</literal>
> +     must be set in order to use the ACME module.
> +     Certificates will be regenerated from new on the next renewal date. The credentials for simp-le are

```suggestion
     Certificates will be regenerated anew on the next renewal date. The credentials for simp-le are
```
