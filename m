From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sh: ps: command not found on darwin
Date: Thu, 11 Apr 2019 00:43:30 +0000
Message-ID: <59289.c481922684@nixpkgs.nixlore.dev>
In-Reply-To: <59289@nixpkgs.nixlore.dev>
References: <59289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59289#issuecomment-481922684
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/build-managers/cmake/default.nix#L63

But you need to use Nixpkgs stdenv for propagation to work.
