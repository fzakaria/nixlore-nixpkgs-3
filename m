From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pykms: fix/enhance logging
Date: Tue, 14 Apr 2020 16:40:28 +0000
Message-ID: <81366.rc408280242@nixpkgs.nixlore.dev>
In-Reply-To: <81366.rc407180229@nixpkgs.nixlore.dev>
References: <81366@nixpkgs.nixlore.dev> <81366.rc407180229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81366#discussion_r408280242
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/pykms/default.nix b/pkgs/tools/networking/pykms/default.nix
> @@ -29,6 +29,29 @@ let
>      fi
>    '');
>  
> +  loggingPatch =

@Mic92 And if I delete the branch?
