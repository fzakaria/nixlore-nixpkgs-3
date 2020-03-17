From: "sjfloat" <sjfloat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmidiarp: init at 0.6.5
Date: Tue, 17 Mar 2020 18:20:07 +0000
Message-ID: <82795.rc393880998@nixpkgs.nixlore.dev>
In-Reply-To: <82795.rc393874101@nixpkgs.nixlore.dev>
References: <82795@nixpkgs.nixlore.dev> <82795.rc393874101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82795#discussion_r393880998
X-GitHub-Login: sjfloat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/qmidiarp/default.nix b/pkgs/applications/audio/qmidiarp/default.nix
> @@ -0,0 +1,43 @@
> +{ stdenv
> +, fetchgit
> +, automake
> +, autoreconfHook
> +, lv2
> +, pkg-config
> +, qt5

I'm a little afraid of this becoming circular as I'm following advise from comments from an earlier PR.
