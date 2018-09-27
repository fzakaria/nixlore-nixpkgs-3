From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-unstable advanced despite timeouts in tested
Date: Thu, 27 Sep 2018 10:54:50 +0000
Message-ID: <47419.c425047594@nixpkgs.nixlore.dev>
In-Reply-To: <47419@nixpkgs.nixlore.dev>
References: <47419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47419#issuecomment-425047594
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checking the out-path of the tested aggregate:

`nix path-info /nix/store/qyvy2six4gb2r275g25whfgdzf2wf2fk-nixos-19.03pre153673.a70d3bab72d --store https://cache.nixos.org`

is a positive match, so the failures appear to be false negatives at least.
