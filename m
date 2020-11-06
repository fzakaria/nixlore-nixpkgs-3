From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: Rudimentary documentation for Subversion-inside-Apache HTTP.
Date: Fri, 06 Nov 2020 22:30:49 +0000
Message-ID: <78168.rc519037488@nixpkgs.nixlore.dev>
In-Reply-To: <78168.patch.aaad9fd0daad@nixpkgs.nixlore.dev>
References: <78168@nixpkgs.nixlore.dev> <78168.patch.aaad9fd0daad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78168#discussion_r519037488
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/subversion.xml b/nixos/doc/manual/configuration/subversion.xml
> @@ -0,0 +1,140 @@
> [...]
> +  xlink:href="http://svnbook.red-bean.com/en/1.7/svn-book.html#svn.serverconfig.choosing">variety
> +  of protocols</link> for communication between client and server.
> + </para>
> + <section xml:id="module-services-subversion-apache-httpd">
> +  <title>Subversion inside Apache HTTP</title>
> +
> +   <para>
> +   This section focuses on confuring a web-based server on top of

s/confuring/configuring/
