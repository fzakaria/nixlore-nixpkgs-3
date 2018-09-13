From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tsung: Add package tsung version 1.7.0
Date: Thu, 13 Sep 2018 09:54:14 +0000
Message-ID: <46577.rc217325976@nixpkgs.nixlore.dev>
In-Reply-To: <46577.patch.a3378c5088b8@nixpkgs.nixlore.dev>
References: <46577@nixpkgs.nixlore.dev> <46577.patch.a3378c5088b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46577#discussion_r217325976
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/tsung/default.nix b/pkgs/applications/networking/tsung/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    longDescription = ''
> +      Tsung is a distributed load testing tool. It is protocol-independent and
> +      can currently be used to stress HTTP, WebDAV, SOAP, PostgreSQL, MySQL,
> +      AMQP, MQTT, LDAP and Jabber/XMPP servers.
> +    '';
> +    license = licenses.gpl2;
> +    maintainers = [ maintainers.uskudnik ];
> +    priority = 1;

What's the rationale behind this priority?
