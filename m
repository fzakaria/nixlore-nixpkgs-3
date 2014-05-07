From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Referencing a package from config.nix seems to imply a different stdenv
Date: Wed, 07 May 2014 09:41:04 +0000
Message-ID: <2530.c42407600@nixpkgs.nixlore.dev>
In-Reply-To: <2530@nixpkgs.nixlore.dev>
References: <2530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2530#issuecomment-42407600
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are `/Users/johnw/Projects/nixpkgs` and `/Users/johnw/src/nixpkgs` the same path on your system? Your `NIX_PATH` refers to both of them, which doesn't seem right.
