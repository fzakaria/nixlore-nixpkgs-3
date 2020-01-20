From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] string-machine: init at unstable-2020-01-20
Date: Mon, 20 Jan 2020 15:12:02 +0000
Message-ID: <74041.rc368597091@nixpkgs.nixlore.dev>
In-Reply-To: <74041.rc368322824@nixpkgs.nixlore.dev>
References: <74041@nixpkgs.nixlore.dev> <74041.rc368322824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74041#discussion_r368597091
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/string-machine/default.nix b/pkgs/applications/audio/string-machine/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  ];
> +
> +  makeFlags = [
> +    "PREFIX=$(out)"
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/jpcima/string-machine;

Thanks, all done.
