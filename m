From: "bfortz" <bfortz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] cplex: init at 12.8
Date: Sat, 04 Aug 2018 14:52:48 +0000
Message-ID: <44029.rc207710469@nixpkgs.nixlore.dev>
In-Reply-To: <44029.rc207709787@nixpkgs.nixlore.dev>
References: <44029@nixpkgs.nixlore.dev> <44029.rc207709787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44029#discussion_r207710469
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/cplex/default.nix b/pkgs/applications/science/math/cplex/default.nix
> @@ -0,0 +1,81 @@
> +{ stdenv, makeWrapper, openjdk, gtk2, xorg, glibcLocales, releasePath ? null }:

No need to apologize, I appreciate the feedback as I am quite a newbie here, and is good to have some mentoring. I like the config idea, it should also be ported to renoise to imho (I inspired myself from the renoise build for this one).
