From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] FIDO2 luks support
Date: Thu, 16 Jan 2020 15:01:08 +0000
Message-ID: <77826.rc367466355@nixpkgs.nixlore.dev>
In-Reply-To: <77826.patch.b02d4793234b@nixpkgs.nixlore.dev>
References: <77826@nixpkgs.nixlore.dev> <77826.patch.b02d4793234b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77826#discussion_r367466355
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/luks-file-systems.xml b/nixos/doc/manual/configuration/luks-file-systems.xml
> @@ -37,4 +37,37 @@ Enter passphrase for /dev/disk/by-uuid/3f6b0024-3a44-4fde-a43a-767b872abe5d: ***
>    on an encrypted partition, it is necessary to add the following grub option:
>  <programlisting><xref linkend="opt-boot.loader.grub.enableCryptodisk"/> = true;</programlisting>
>   </para>
> +  <section xml:id="sec-luks-file-systems-fido2">
> +  <title>FIDO2</title>
> +
> +  <para>
> +   NixOS also supports unlocking your LUKS-Encrypted file system using an FIDO2 compatibly token. In the following example, we create a new FIDO2 credential

```suggestion
   NixOS also supports unlocking your LUKS-Encrypted filesystem using a FIDO2 compatible token. In the following example, we will create a new FIDO2 credential
```
