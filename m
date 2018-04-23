From: "nyarly" <nyarly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] (jira-cli) init at 2.2
Date: Mon, 23 Apr 2018 18:54:25 +0000
Message-ID: <30833.rc183501820@nixpkgs.nixlore.dev>
In-Reply-To: <30833.rc183282297@nixpkgs.nixlore.dev>
References: <30833@nixpkgs.nixlore.dev> <30833.rc183282297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30833#discussion_r183501820
X-GitHub-Login: nyarly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5097,6 +5097,26 @@ in {
> [...]
> +        sha256 = "5cb9b6cdb5ce5e8216533e342d3e1b418ddd210466834061966d7dc1a4736f2d";
> +      };
> +      propagatedBuildInputs = [ self.six ];
> +
> +      #
> +      doCheck = false;
> +
> +      meta = with pkgs.stdenv.lib; {

I have no idea about the homepage. I assume pypi2nix would've added that if it were available from pypi.

As to maintainer: should I add myself?
