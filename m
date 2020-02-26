From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rl-2003: mention python driver
Date: Wed, 26 Feb 2020 02:54:24 +0000
Message-ID: <80848.rc384249800@nixpkgs.nixlore.dev>
In-Reply-To: <80848.rc384248591@nixpkgs.nixlore.dev>
References: <80848@nixpkgs.nixlore.dev> <80848.rc384248591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80848#discussion_r384249800
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2003.xml b/nixos/doc/manual/release-notes/rl-2003.xml
> @@ -75,6 +75,24 @@ services.xserver.displayManager.defaultSession = "xfce+icewm";
> [...]
> +     a transitory period to rewrite their tests to use the Python implementation. Users of the Perl driver will see
> +     this warning everytime they use it:
> +<screen>
> +<prompt>$ </prompt>warning: Perl VM tests are deprecated and will be removed for 20.09.
> +Please update your tests to use the python test driver.
> +See https://github.com/NixOS/nixpkgs/pull/71684 for details.
> +</screen>
> +     API compatibility is planned to be kept for at least the next release with the perl driver.

Feel free to change it :+1: I think it was a bit of a mistake on my part to claim that **I** should make this PR, when it turns out I'm becoming more over extended :rofl:
