From: "ThysBallard" <ThysBallard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faustlive: init at 2017-12-05
Date: Thu, 23 Aug 2018 23:50:02 +0000
Message-ID: <45493.rc212489141@nixpkgs.nixlore.dev>
In-Reply-To: <45493.rc212425347@nixpkgs.nixlore.dev>
References: <45493@nixpkgs.nixlore.dev> <45493.rc212425347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45493#discussion_r212489141
X-GitHub-Login: ThysBallard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/faust/faustlive.nix b/pkgs/applications/audio/faust/faustlive.nix
> @@ -0,0 +1,48 @@
> +{ stdenv
> +, fetchgit
> +, llvm
> +, gnumake

Sorry, that was a leftover from an earlier version of the expression.
