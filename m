From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpd: fix on i686
Date: Mon, 13 Feb 2017 00:26:31 +0000
Message-ID: <22717.rc100709848@nixpkgs.nixlore.dev>
In-Reply-To: <22717.patch.21cb82f34b04@nixpkgs.nixlore.dev>
References: <22717@nixpkgs.nixlore.dev> <22717.patch.21cb82f34b04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22717#discussion_r100709848
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mpd/default.nix b/pkgs/servers/mpd/default.nix
> @@ -39,6 +39,8 @@ in stdenv.mkDerivation rec {
>      sha256 = "0a4psqsf71vc6hfgyv55jclsx8yb7lf4w840qlq6cq8j3hsjaavi";
>    };
>  
> +  patches = [ ./i386.patch ];

Can you add a comment, that this can be probably removed in the next release?
