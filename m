From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmidiarp: init at 0.6.5
Date: Tue, 17 Mar 2020 19:58:11 +0000
Message-ID: <82795.rc393934171@nixpkgs.nixlore.dev>
In-Reply-To: <82795.rc393874101@nixpkgs.nixlore.dev>
References: <82795@nixpkgs.nixlore.dev> <82795.rc393874101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82795#discussion_r393934171
X-GitHub-Login: symphorien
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

I am not sure about the specifics, but this has something to do with preventing you from pulling dependencies built with different versions of qt by mistake.
We can wait for the review of someone more knowledgeable than me in qt things.
