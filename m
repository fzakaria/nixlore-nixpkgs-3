From: "redvers" <redvers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openspin: init at 2018-10-02
Date: Wed, 19 Sep 2018 01:20:06 +0000
Message-ID: <46753.rc218642673@nixpkgs.nixlore.dev>
In-Reply-To: <46753.rc218340340@nixpkgs.nixlore.dev>
References: <46753@nixpkgs.nixlore.dev> <46753.rc218340340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46753#discussion_r218642673
X-GitHub-Login: redvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openspin/default.nix b/pkgs/development/compilers/openspin/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "parallaxinc";
> +    repo = "OpenSpin";
> +    rev = "7bbc030c2967e5d266a076c0a1a5ce4c21ae7b06";
> +    sha256 = "19xxfapvyskimpkg9g76rd9j4gcfikmpdx2mf599w1yzwcnx10s9";
> +  };
> +
> +  doCheck = true;

cargocult from the example expressions in the nix manual.  I'm new to this :)

I'll remove it.

Thanks for your thoroughness, I appreciate it.

One final question - when I do these updates and push the changes, do I still have to squish them down to one single commit for the PR?  Apparently when I did it last time it ate all the review data from above because the references no longer existed.

Is that right?

Thanks,
