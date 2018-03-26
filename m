From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages_8_x.re-natal: init at 0.8.2
Date: Mon, 26 Mar 2018 03:39:50 +0000
Message-ID: <37701.c376037786@nixpkgs.nixlore.dev>
In-Reply-To: <37701@nixpkgs.nixlore.dev>
References: <37701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37701#issuecomment-376037786
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are a few [dependencies](https://github.com/drapanjanas/re-natal#dependencies) of  `re-natal` that should be wrapped/passed as buildInputs.

https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/node-packages/default-v8.nix
