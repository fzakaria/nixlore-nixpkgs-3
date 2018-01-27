From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pmidi: init at 1.7.1
Date: Sat, 27 Jan 2018 22:22:05 +0000
Message-ID: <34344.rc164283165@nixpkgs.nixlore.dev>
In-Reply-To: <34344.rc164283057@nixpkgs.nixlore.dev>
References: <34344@nixpkgs.nixlore.dev> <34344.rc164283057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34344#discussion_r164283165
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/pmidi/default.nix b/pkgs/applications/audio/pmidi/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +    sha256 = sourceSha256;
> +  };
> +
> +  buildInputs = [ alsaLib ];
> +
> +  meta = with stdenv.lib; {
> +    description = "";
> +    maintainers = with maintainers; [ lheckemann ];

Whoops, my mistake! I thought I'd finished that stuff. It's in fact GPLv2 (see contents of source tarball). Thanks for the pointers.
