From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: 5.1.22 -> 5.1.24
Date: Sun, 23 Jul 2017 23:03:25 +0000
Message-ID: <27596.rc128932240@nixpkgs.nixlore.dev>
In-Reply-To: <27596.patch.ee6edb8af5f0@nixpkgs.nixlore.dev>
References: <27596@nixpkgs.nixlore.dev> <27596.patch.ee6edb8af5f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27596#discussion_r128932240
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix b/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix
> @@ -63,8 +63,6 @@ stdenv.mkDerivation {
>      do
>          cd $i
>          # Files within the guest additions ISO are using DOS line endings

Probably would make sense to remove this comment as well, because it would otherwise be quite confusing.
