From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Create top-level fonts namespace
Date: Mon, 26 Sep 2016 06:24:43 +0000
Message-ID: <18928.rc80413348@nixpkgs.nixlore.dev>
In-Reply-To: <18928.patch.3ed7992f6aef@nixpkgs.nixlore.dev>
References: <18928@nixpkgs.nixlore.dev> <18928.patch.3ed7992f6aef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18928#discussion_r80413348
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1703.xml b/nixos/doc/manual/release-notes/rl-1703.xml
> @@ -34,6 +34,9 @@ following incompatible changes:</para>
>        <literal>gtk</literal>, <literal>gtkmm</literal> and several others.
>        Now you need to use versioned attributes, like <literal>gnome3</literal>.
>      </para>
> +    <para>
> +      All font packages have been moved into `nixpkgs.fonts`.

Note that this is not Markdown, so please use something like `<literal>` instead of backticks.
