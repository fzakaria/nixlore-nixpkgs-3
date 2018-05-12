From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.bitstring: 2.1.1 -> 3.0.0
Date: Sat, 12 May 2018 23:06:20 +0000
Message-ID: <40034.c388589408@nixpkgs.nixlore.dev>
In-Reply-To: <40034@nixpkgs.nixlore.dev>
References: <40034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40034#issuecomment-388589408
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to break `libbap` on darwin (which currently builds on master).
