From: "fatmalama" <fatmalama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: add a callNode2nix similar to callCabal2nix
Date: Tue, 18 Oct 2022 07:37:58 +0000
Message-ID: <62219.c1281942149@nixpkgs.nixlore.dev>
In-Reply-To: <62219@nixpkgs.nixlore.dev>
References: <62219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62219#issuecomment-1281942149
X-GitHub-Login: fatmalama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found [this implementation](https://github.com/eviefp/roll/blob/5bcb0371fcae26b773573bafa9509429e59f30e0/nix/callNode2Nix.nix) of callNode2Nix searching on github, but there's no LICENSE on that project. it's basically it calls node2nix on the buildPhase and copies to $out on installPhase
