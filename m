From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/httpd: modernize module standards
Date: Fri, 17 Apr 2020 00:03:40 +0000
Message-ID: <85043.rc409917072@nixpkgs.nixlore.dev>
In-Reply-To: <85043.patch.7bc9f24fb646@nixpkgs.nixlore.dev>
References: <85043@nixpkgs.nixlore.dev> <85043.patch.7bc9f24fb646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85043#discussion_r409917072
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
> @@ -203,6 +203,25 @@ environment.systemPackages = [
> [...]
> +     <literal>services.httpd.user</literal> and
> +     <literal>services.httpd.group</literal>). As a consequence, all files that
> +     are needed for httpd to run (included configuration fragments, SSL
> +     certificates and keys, etc.) must now be readable by this less privileged
> +     user/group.
> +    </para>
> +    <para>
> +     The default value for <link linkend="opt-services.httpd.mpm">services.httpd.mpm</link>

```suggestion
     The default value for <xref linkend="opt-services.httpd.mpm"/>
```
