From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s4cmd: init at 2.0.1
Date: Sun, 15 Jul 2018 15:15:29 +0000
Message-ID: <43459.rc202545847@nixpkgs.nixlore.dev>
In-Reply-To: <43459.rc202233641@nixpkgs.nixlore.dev>
References: <43459@nixpkgs.nixlore.dev> <43459.rc202233641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43459#discussion_r202545847
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/s4cmd/default.nix b/pkgs/tools/networking/s4cmd/default.nix
> @@ -0,0 +1,35 @@
> +{ stdenv, python3Packages }:

Ok, I'll leave it as `python3Packages` then, since that very clearly shows it's compatible with python3, and is unlikely to have support dropped by upstream anytime soon.

Is there an issue/RFC/ticket/PR discussing some of the 2 to 3 migration plans/strategies/thoughts?  Curious to learn more.  Seems like we can just follow whatever upstream does for individual packages without having to take initiative ourselves.
