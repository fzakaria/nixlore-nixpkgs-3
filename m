From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wine: support on Darwin
Date: Tue, 22 Aug 2017 20:18:04 +0000
Message-ID: <8849.c324139744@nixpkgs.nixlore.dev>
In-Reply-To: <8849@nixpkgs.nixlore.dev>
References: <8849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8849#issuecomment-324139744
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm playing around with this a little. Everything compiles, but execution halts with a segfault:
https://github.com/knedlsepp/nixpkgs/blob/fix-wine-on-darwin/pkgs/misc/emulators/wine/darwin.nix
