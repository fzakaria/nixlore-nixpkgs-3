From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Changelog meta entry
Date: Sun, 28 Apr 2019 16:39:18 +0000
Message-ID: <60371.rc279202162@nixpkgs.nixlore.dev>
In-Reply-To: <60371.patch.7f1a66b9882f@nixpkgs.nixlore.dev>
References: <60371@nixpkgs.nixlore.dev> <60371.patch.7f1a66b9882f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60371#discussion_r279202162
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/meta.xml b/doc/meta.xml
> @@ -150,6 +150,19 @@ hello-2.3  A program that produces a familiar, friendly greeting
> [...]
> +     <varname>changelog</varname>
> +    </term>
> +    <listitem>
> +     <para>
> +      A link or a list of links to the location of Changelog for a package.
> +     A link may use expansion to refer to the correct changelog version.
> +             Example:
> +      <literal>"http://git.savannah.gnu.org/cgit/hello.git/tree/NEWS?h=v${version}"</literal>

```suggestion
      <literal>"https://git.savannah.gnu.org/cgit/hello.git/plain/NEWS?h=v${version}"</literal>
```
I think I prefer the plain text changelog link. Any reason not to use that?
