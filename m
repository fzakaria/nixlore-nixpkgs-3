From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wrapGAppsHook: use it for some more packages
Date: Thu, 30 Nov 2017 23:55:31 +0000
Message-ID: <32210.rc154236014@nixpkgs.nixlore.dev>
In-Reply-To: <32210.patch.0c402c605699@nixpkgs.nixlore.dev>
References: <32210@nixpkgs.nixlore.dev> <32210.patch.0c402c605699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32210#discussion_r154236014
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/transmission/default.nix b/pkgs/applications/networking/p2p/transmission/default.nix
> @@ -43,8 +44,6 @@ stdenv.mkDerivation rec {
>  
>    preFixup = optionalString enableGTK3 /* gsettings schemas for file dialogues */ ''

This comment can be also removed.
