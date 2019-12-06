From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `lib.strings.intersperse` -> `lib.lists.intersperse`.
Date: Fri, 06 Dec 2019 15:27:01 +0000
Message-ID: <75102.rc354886838@nixpkgs.nixlore.dev>
In-Reply-To: <75102.patch.8527821b1a2e@nixpkgs.nixlore.dev>
References: <75102@nixpkgs.nixlore.dev> <75102.patch.8527821b1a2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75102#discussion_r354886838
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2003.xml b/nixos/doc/manual/release-notes/rl-2003.xml
> @@ -205,6 +205,12 @@
>        This has led to drastically reduced closed sizes for some rust crates since development dependencies are now in the <literal>lib</literal> output.
>      </para>
>     </listitem>
> +   <listitem>
> +    <para>
> +      <literal>lib.lists.intersperse</literal> has been moved to <literal>\

lib.strings -> lib.lists
