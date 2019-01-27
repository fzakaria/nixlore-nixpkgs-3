From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Nixpkgs documentation additions for 19.03
Date: Sun, 27 Jan 2019 07:39:55 +0000
Message-ID: <54659.rc251224167@nixpkgs.nixlore.dev>
In-Reply-To: <54659.patch.a376d624410b@nixpkgs.nixlore.dev>
References: <54659@nixpkgs.nixlore.dev> <54659.patch.a376d624410b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54659#discussion_r251224167
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/functions/trivial-builders.xml b/doc/functions/trivial-builders.xml
> @@ -0,0 +1,84 @@
> [...]
> +       To minimize your dependencies, you should only use this if you
> +       are sure you will need a C compiler as part of running your command.
> +    </para>
> +   </listitem>
> +  </varlistentry>
> +  <varlistentry>
> +   <term>
> +    <literal>writeTextFile</literal>

maybe mention `writeText`, `writeTextDir`, `writeScript`, `writeScriptBin` and say those are specialization of `makeTextFile`.

I see those have doc and examples attached in `trivial-builders.nix`, maybe it should be possible to use some autodocs here?
