From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failing Darwin packages
Date: Sun, 27 Nov 2016 23:10:20 +0000
Message-ID: <18067.c263154870@nixpkgs.nixlore.dev>
In-Reply-To: <18067@nixpkgs.nixlore.dev>
References: <18067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18067#issuecomment-263154870
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libmemcached must be some kind of general hydra/nix problem https://github.com/NixOS/nixpkgs/pull/15231 Hydra consistently outputs wrong hashes for a file it tries to download: https://hydra.nixos.org/build/43986509/nixlog/1/raw
