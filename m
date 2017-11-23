From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Adds missing documentation for copyFileFromHost in NixOS tests
Date: Thu, 23 Nov 2017 14:09:36 +0000
Message-ID: <31972.rc152809220@nixpkgs.nixlore.dev>
In-Reply-To: <31972.patch.1200f9b9e268@nixpkgs.nixlore.dev>
References: <31972@nixpkgs.nixlore.dev> <31972.patch.1200f9b9e268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31972#discussion_r152809220
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/writing-nixos-tests.xml b/nixos/doc/manual/development/writing-nixos-tests.xml
> @@ -262,8 +262,14 @@ startAll;
>      <literal>waitForWindow(qr/Terminal/)</literal>.</para></listitem>
>    </varlistentry>
> 
> +  <varlistentry>
> +    <term><methodname>copyFileFromHost</methodname></term>
> +    <listitem><para>Copies a file from host to machine, e.g.,
> +    <literal>copyFileFromHost("myfile", "/etc/my/important/file")</literal>.</para></listitem>

Can you add more about the params, like the left param is the source file on the host, relative to what, and the second file is the destination on the VM?
