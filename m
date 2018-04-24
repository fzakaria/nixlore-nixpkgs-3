From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pari: Make pthread optional, remove unstable
Date: Tue, 24 Apr 2018 11:46:53 +0000
Message-ID: <39377.rc183699032@nixpkgs.nixlore.dev>
In-Reply-To: <39377.rc183588262@nixpkgs.nixlore.dev>
References: <39377@nixpkgs.nixlore.dev> <39377.rc183588262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39377#discussion_r183699032
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/pari/default.nix b/pkgs/applications/science/math/pari/default.nix
> @@ -15,10 +17,10 @@ stdenv.mkDerivation rec {

You're right
