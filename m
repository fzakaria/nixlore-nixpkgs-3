From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/manual: document WPA2 enterprise configuration when declaratively configuring wifi networks
Date: Mon, 15 Oct 2018 22:21:59 +0000
Message-ID: <48476.rc225336326@nixpkgs.nixlore.dev>
In-Reply-To: <48476.rc225294216@nixpkgs.nixlore.dev>
References: <48476@nixpkgs.nixlore.dev> <48476.rc225294216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48476#discussion_r225336326
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/wireless.xml b/nixos/doc/manual/configuration/wireless.xml
> @@ -32,6 +32,33 @@
> [...]
> +  <emphasis>Note: please keep in mind that the configuration file will be written to a store path
> +  which is world-readable!</emphasis>
> +
> +  To avoid leaking your cleartext-password, <literal>wpa_supplicant.conf</literal> allows to
> +  specify a hashed password using a configuration like this: <literal>password=hash:{your-hashed-password}</literal>.
> +  Such a password can be a an NTLM password which can be generated with the following command:
> +<programlisting>
> +echo -n $YOURPASSWORD | iconv -t utf16le | openssl md4

sorry, hit the wrong button.
Please give me time until tomorrow, then I’ll write a detailed answer :)
