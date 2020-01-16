From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] FIDO2 luks support
Date: Thu, 16 Jan 2020 15:02:18 +0000
Message-ID: <77826.rc367467022@nixpkgs.nixlore.dev>
In-Reply-To: <77826.patch.a5798cf78ea3@nixpkgs.nixlore.dev>
References: <77826@nixpkgs.nixlore.dev> <77826.patch.a5798cf78ea3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77826#discussion_r367467022
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2003.xml b/nixos/doc/manual/release-notes/rl-2003.xml
> @@ -441,6 +441,12 @@ users.users.me =
>         now uses the short rather than full version string.
>       </para>
>     </listitem>
> +    <listitem>
> +    <para>
> +    It is now possible to unlock LUKS-Encrypted file systems using an FIDO2 token

```suggestion
    It is now possible to unlock LUKS-Encrypted filesystems using a FIDO2 token
```
