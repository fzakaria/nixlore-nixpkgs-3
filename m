From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pykms: fix/enhance logging
Date: Tue, 14 Apr 2020 14:12:59 +0000
Message-ID: <81366.rc408168837@nixpkgs.nixlore.dev>
In-Reply-To: <81366.rc407180229@nixpkgs.nixlore.dev>
References: <81366@nixpkgs.nixlore.dev> <81366.rc407180229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81366#discussion_r408168837
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/pykms/default.nix b/pkgs/tools/networking/pykms/default.nix
> @@ -29,6 +29,29 @@ let
>      fi
>    '');
>  
> +  loggingPatch =

Usually, referring to the patch via something like https://github.com/$upstreamOwner/$upstreamRepo/pull/$pr/commits/$commitID.patch should be stable, at least as long as the fork still has this commit on some branch. But I agree, moving to a separate file might also be okay.
