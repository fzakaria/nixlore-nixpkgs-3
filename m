From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dune: 1.8.2 -> 1.9.0
Date: Wed, 10 Apr 2019 21:20:50 +0000
Message-ID: <59263.c481869863@nixpkgs.nixlore.dev>
In-Reply-To: <59263@nixpkgs.nixlore.dev>
References: <59263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59263#issuecomment-481869863
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's also check if `dune` is able to build other packages:

@GrahamcOfBorg build ocamlPackages.conduit
