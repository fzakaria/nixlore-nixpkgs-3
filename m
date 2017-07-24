From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: 5.1.22 -> 5.1.24
Date: Mon, 24 Jul 2017 02:15:26 +0000
Message-ID: <27596.rc128939277@nixpkgs.nixlore.dev>
In-Reply-To: <27596.rc128932240@nixpkgs.nixlore.dev>
References: <27596@nixpkgs.nixlore.dev> <27596.rc128932240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27596#discussion_r128939277
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix b/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix
> @@ -63,8 +63,6 @@ stdenv.mkDerivation {
>      do
>          cd $i
>          # Files within the guest additions ISO are using DOS line endings

oops, yes :D
