From: "konstantinous" <konstantinous@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] kio-gdrive: init at version 1.2.7
Date: Mon, 11 May 2020 16:01:11 +0000
Message-ID: <70754.rc423146975@nixpkgs.nixlore.dev>
In-Reply-To: <70754.rc422240303@nixpkgs.nixlore.dev>
References: <70754@nixpkgs.nixlore.dev> <70754.rc422240303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70754#discussion_r423146975
X-GitHub-Login: konstantinous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/signond/default.nix b/pkgs/development/libraries/signond/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    sed -e "/example/d" -i src/plugins/plugins.pro
> +    #disable tests
> +    sed -i -e '/^SUBDIRS/s/tests//' signon.pro
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A D-Bus service which performs user authentication on behalf of its clients.";
> +    homepage = https://gitlab.com/accounts-sso/signond;

Done.
