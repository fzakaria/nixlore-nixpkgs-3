From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dkimproxy: init at 1.4.1
Date: Sat, 27 May 2017 10:51:51 +0000
Message-ID: <26147.rc118818642@nixpkgs.nixlore.dev>
In-Reply-To: <26147.patch.b90d714dbb6f@nixpkgs.nixlore.dev>
References: <26147@nixpkgs.nixlore.dev> <26147.patch.b90d714dbb6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26147#discussion_r118818642
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/dkimproxy/default.nix b/pkgs/servers/mail/dkimproxy/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  buildInputs = [ perl ];
> +  propagatedBuildInputs = [ Error MailDKIM MIMEtools NetServer ];
> +
> +  meta = with stdenv.lib; {
> +    description = "SMTP-proxy that signs and/or verifies emails";
> +    homepage = http://dkimproxy.sourceforge.net/;
> +    license = licenses.gpl2Plus;
> +    maintainers = [ ];

Do you want to maintain this package?
