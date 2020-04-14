From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pykms: fix/enhance logging
Date: Tue, 14 Apr 2020 14:37:19 +0000
Message-ID: <81366.rc408187724@nixpkgs.nixlore.dev>
In-Reply-To: <81366.rc407180229@nixpkgs.nixlore.dev>
References: <81366@nixpkgs.nixlore.dev> <81366.rc407180229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81366#discussion_r408187724
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/pykms/default.nix b/pkgs/tools/networking/pykms/default.nix
> @@ -29,6 +29,29 @@ let
>      fi
>    '');
>  
> +  loggingPatch =

You can reference the commit instead of the PR. The commit should be immutable even if you delete the PR.
