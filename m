From: "LinArcX" <LinArcX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jcal: init at 0.4.1
Date: Sat, 16 Mar 2019 19:58:06 +0000
Message-ID: <57760.rc266213255@nixpkgs.nixlore.dev>
In-Reply-To: <57760.rc266212912@nixpkgs.nixlore.dev>
References: <57760@nixpkgs.nixlore.dev> <57760.rc266212912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57760#discussion_r266213255
X-GitHub-Login: LinArcX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/jcal/default.nix b/pkgs/development/libraries/jcal/default.nix
> @@ -0,0 +1,28 @@
> +{ stdenv, fetchFromGitHub, autoreconfHook
> +, readline
> +, which

No, it can't be compile without it. i test it before and it throw and error for me.(also readline)
See:
https://www.reddit.com/r/NixOS/comments/b1s53f/cannot_find_which_autogen_cannot_continue/
