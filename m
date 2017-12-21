From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell "stack" package doesn't update to 1.6.1
Date: Thu, 21 Dec 2017 23:56:11 +0000
Message-ID: <32955.c353487476@nixpkgs.nixlore.dev>
In-Reply-To: <32955@nixpkgs.nixlore.dev>
References: <32955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32955#issuecomment-353487476
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need dba09a202b69540be3c1780a9fde04ff84551aa2 (after 9f30660e02102af6ca2976048d2ecea3a3e35639) and nixpkgs-unstable channel is not there yet: https://howoldis.herokuapp.com/
You can override the channel for one operation with `nix-env -f https://github.com/NixOS/nixpkgs/archive/master.tar.gz -iA stack`.
