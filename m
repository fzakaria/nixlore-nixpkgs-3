From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: Rudimentary documentation for Subversion-inside-Apache HTTP.
Date: Sun, 19 Apr 2020 11:10:14 +0000
Message-ID: <78168.rc410879574@nixpkgs.nixlore.dev>
In-Reply-To: <78168.patch.aaad9fd0daad@nixpkgs.nixlore.dev>
References: <78168@nixpkgs.nixlore.dev> <78168.patch.aaad9fd0daad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78168#discussion_r410879574
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/subversion.xml b/nixos/doc/manual/configuration/subversion.xml
> @@ -0,0 +1,135 @@
> [...]
> +   and <literal>services.httpd.documentRoot</literal> appropriately:
> +   </para>
> +
> +    <para>
> +<programlisting>
> +  services.httpd.enable = true;
> +  services.httpd.adminAddr = ...;
> +  services.httpd.documentRoot = ...;

This option no longer exists. See `20.03` release notes.
