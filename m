From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: Rudimentary documentation for Subversion-inside-Apache HTTP.
Date: Fri, 30 Oct 2020 17:40:58 +0000
Message-ID: <78168.rc515272370@nixpkgs.nixlore.dev>
In-Reply-To: <78168.patch.aaad9fd0daad@nixpkgs.nixlore.dev>
References: <78168@nixpkgs.nixlore.dev> <78168.patch.aaad9fd0daad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78168#discussion_r515272370
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/subversion.xml b/nixos/doc/manual/configuration/subversion.xml
> @@ -0,0 +1,133 @@
> [...]
> +    </para>
> +    <para>
> +      The password file pointed to by <literal>AuthUserFile</literal> can be created as follows:
> +    </para>
> +    <para>
> +<programlisting>
> +htpasswd -cs PASSWORD_FILE USER_NAME
> +</programlisting>

IIRC the preferred way in docbook is this:
```
<screen>
<prompt>$ </prompt> htpasswd -cs ...
</screen>
```
