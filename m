From: "Valodim" <Valodim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] package etesync-dav
Date: Wed, 22 Jan 2020 12:20:42 +0000
Message-ID: <76886.rc369528118@nixpkgs.nixlore.dev>
In-Reply-To: <76886.rc369358727@nixpkgs.nixlore.dev>
References: <76886@nixpkgs.nixlore.dev> <76886.rc369358727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76886#discussion_r369528118
X-GitHub-Login: Valodim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/etesync/default.nix b/pkgs/development/python-modules/etesync/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    pytest
> +  ];
> +
> +  checkPhase = ''
> +    pytest tests/test_collections.py
> +    pytest tests/test_crypto.py
> +  '';
> +}

whoops. done, sorry about that.

I feel kind of bad causing human roundtrips on stuff like this :hurtrealbad: but also man there is a lot of stuff to remember. Can't stuff like this be encoded in CI roundrips and admonished by bots? Anyways, thanks for your work!
