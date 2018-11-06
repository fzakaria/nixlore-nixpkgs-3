From: "DIzFer" <DIzFer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Docs: Add chapter on Profiles
Date: Tue, 06 Nov 2018 21:55:26 +0000
Message-ID: <49821.rc231308050@nixpkgs.nixlore.dev>
In-Reply-To: <49821.rc231173413@nixpkgs.nixlore.dev>
References: <49821@nixpkgs.nixlore.dev> <49821.rc231173413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49821#discussion_r231308050
X-GitHub-Login: DIzFer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/profiles/hardened.xml b/nixos/doc/manual/configuration/profiles/hardened.xml
> @@ -0,0 +1,22 @@
> [...]
> + <title>Hardened</title>
> + <para>
> +  A profile with most (vanilla) hardening options enabled by default,
> +  potentially at the cost of features and performance.
> + </para>
> + <para>
> +  This includes a hardened kernel, and limiting the system information
> +  available to procesess via de <filename>/sys</filename> and

My spanish brain keeps trying to swap "th" with "d" when I'm tired :P. Both fixed in 3, 2, 1...
