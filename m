From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buku: 3.8 -> 4.1
Date: Wed, 30 Jan 2019 18:38:40 +0000
Message-ID: <54838.rc252384670@nixpkgs.nixlore.dev>
In-Reply-To: <54838.rc252047207@nixpkgs.nixlore.dev>
References: <54838@nixpkgs.nixlore.dev> <54838.rc252047207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54838#discussion_r252384670
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/buku/default.nix b/pkgs/applications/misc/buku/default.nix
> @@ -1,14 +1,14 @@
>  { stdenv, python3, fetchFromGitHub, fetchpatch }:

You are right, I built buku from my overlay and not the patched one.
I have to keep in mind to deactivate all overlays!
