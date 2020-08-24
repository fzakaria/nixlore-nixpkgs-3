From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sanoid: fix sanoid.conf generation
Date: Mon, 24 Aug 2020 15:07:03 +0000
Message-ID: <83904.rc475685560@nixpkgs.nixlore.dev>
In-Reply-To: <83904.r473593733@nixpkgs.nixlore.dev>
References: <83904@nixpkgs.nixlore.dev> <83904.r473593733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83904#discussion_r475685560
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
> @@ -128,6 +128,16 @@
>       documentation for instructions.
>      </para>
>     </listitem>
> +   <listitem>
> +     <para>
> +       <literal>services.sanoid.datasets.*.useTemplate</literal> has been renamed to
> +       <literal>services.sanoid.datasets.*.useTemplate</literal> to match upstream name.

```suggestion
       <literal>services.sanoid.datasets.*.use_template</literal> to match upstream name.
```
