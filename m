From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: gettext: refactor and split in multiple packages
Date: Thu, 06 Feb 2020 15:14:07 +0000
Message-ID: <79171.rc375893253@nixpkgs.nixlore.dev>
In-Reply-To: <79171.patch.539417ba74dc@nixpkgs.nixlore.dev>
References: <79171@nixpkgs.nixlore.dev> <79171.patch.539417ba74dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79171#discussion_r375893253
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2003.xml b/nixos/doc/manual/release-notes/rl-2003.xml
> @@ -623,6 +623,14 @@ auth required pam_succeed_if.so uid >= 1000 quiet
>      via <option>boot.initrd.luks.fido2Support</option>.
>      </para>
>     </listitem>
> +   <listitem>
> +    <para>
> +     The <package>gettext</package> has been split into 3 components:
> +     <package>gettext-runtime</package>, <package>gettext-tools</package>
> +     and <package>libtextstyle</package>. As a convinience, <package>gettext</package>

```suggestion
     and <package>libtextstyle</package>. As a convenience, <package>gettext</package>
```
