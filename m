From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] light: 1.1.2 -> 1.2, use new udev support instead of setuid wrapper.
Date: Mon, 01 Oct 2018 13:07:41 +0000
Message-ID: <47554.rc221601411@nixpkgs.nixlore.dev>
In-Reply-To: <47554.patch.7180706a66c2@nixpkgs.nixlore.dev>
References: <47554@nixpkgs.nixlore.dev> <47554.patch.7180706a66c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47554#discussion_r221601411
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1903.xml b/nixos/doc/manual/release-notes/rl-1903.xml
> @@ -105,6 +105,14 @@
>       <varname>rabbitmq-server</varname>.
>      </para>
>     </listitem>
> +   <listitem>
> +     <para>
> +       The <literal>light</literal> module no longer use setuids binary, but

typo I introduced: setuid binaries
