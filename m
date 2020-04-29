From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmux: install manpages
Date: Wed, 29 Apr 2020 15:31:33 +0000
Message-ID: <86296.rc417408517@nixpkgs.nixlore.dev>
In-Reply-To: <86296.rc417251503@nixpkgs.nixlore.dev>
References: <86296@nixpkgs.nixlore.dev> <86296.rc417251503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86296#discussion_r417408517
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tmux/default.nix b/pkgs/tools/misc/tmux/default.nix
> @@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
>    pname = "tmux";
>    version = "3.1";
>  
> -  outputs = [ "out" "man" ];
> +  outputs = [ "out" ];

> I think this line is redundant if you only want to have the `"out"` output.

Oh yes, I agree. I'll change this in a second.
