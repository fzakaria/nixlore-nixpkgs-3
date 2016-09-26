From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [WIP] nixos-doc: add reviewing contributions chapter
Date: Mon, 26 Sep 2016 10:32:24 +0000
Message-ID: <18972.rc80448058@nixpkgs.nixlore.dev>
In-Reply-To: <18972.patch.bf86f9f016e8@nixpkgs.nixlore.dev>
References: <18972@nixpkgs.nixlore.dev> <18972.patch.bf86f9f016e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18972#discussion_r80448058
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/reviewing-contributions.xml b/nixos/doc/manual/development/reviewing-contributions.xml
> @@ -0,0 +1,257 @@
> [...]
> +  </listitem>
> +  <listitem><para>Checking that the package versioning is fitting the guidelines.</para></listitem>
> +  <listitem><para>Checking that the commit name is fitting the guidelines.</para></listitem>
> +  <listitem><para>Checking that the meta field contains correct information.</para>
> +    <itemizedlist>
> +      <listitem><para>License must be checked to be fitting upstream license.</para></listitem>
> +      <listitem><para>Platforms should be set or the package will not get binary substitutes.</para></listitem>
> +      <listitem><para>If there is no maintainer, propose the submitter to become the maintainer.</para></listitem>

That should go in the package update section.

A person _MUST_ become the maintainer of the new package he proposes.
