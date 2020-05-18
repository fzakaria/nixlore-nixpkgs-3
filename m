From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/acme: more 20.03 release notes updates
Date: Mon, 18 May 2020 09:46:09 +0000
Message-ID: <87911.rc426501848@nixpkgs.nixlore.dev>
In-Reply-To: <87911.patch.50361cce6399@nixpkgs.nixlore.dev>
References: <87911@nixpkgs.nixlore.dev> <87911.patch.50361cce6399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87911#discussion_r426501848
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2003.xml b/nixos/doc/manual/release-notes/rl-2003.xml
> @@ -1145,11 +1145,29 @@ systemd.services.nginx.serviceConfig.User = lib.mkForce "root";
> [...]
> +        <literal>security.acme.email</literal>/<literal>security.acme.certs.&lt;name&gt;.email</literal>.
> +        If you have several certificates, this may trigger Let's-Encrypt account rate limits during the update
> +        (currently max. 10 accounts each 3h). To prevent this, you can use the same email-address for all your
> +        certificates.
> +       </para>
> +      </listitem>
> +      <listitem><para>By default, now "ec384"-certificates are created instead of rsa-certificates.
> +        You may want to change this by setting <literal>security.acme.certs.&lt;name&gt;.keyType</literal>

This should be a link referring to the option specified here.
