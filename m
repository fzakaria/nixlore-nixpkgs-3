From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Postgis 2.1.4 support
Date: Sat, 22 Jul 2017 06:42:20 +0000
Message-ID: <5926.c317160743@nixpkgs.nixlore.dev>
In-Reply-To: <5926@nixpkgs.nixlore.dev>
References: <5926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5926#issuecomment-317160743
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently trying to make this work for darwin. There's actually a typo in `buil{d|t}Inputs`. That's probably why it needs some extra manual `preConfigure` and `NIX_LDFLAGS`.
