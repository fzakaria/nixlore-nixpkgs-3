From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] influxdb: 0.9.4 -> 0.13.0
Date: Sun, 12 Jun 2016 13:48:24 +0000
Message-ID: <16172.c225435810@nixpkgs.nixlore.dev>
In-Reply-To: <16172@nixpkgs.nixlore.dev>
References: <16172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16172#issuecomment-225435810
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm you can try to use `go2nix merge` from https://github.com/kamilchm/go2nix#for-nixers---packaging-go-applications to reuse Go dependencies from `go-modules/libs.json`.
