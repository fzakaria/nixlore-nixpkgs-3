From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] rust uplift for 17.03
Date: Fri, 30 Jun 2017 08:39:31 +0000
Message-ID: <26970.c312210535@nixpkgs.nixlore.dev>
In-Reply-To: <26970@nixpkgs.nixlore.dev>
References: <26970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26970#issuecomment-312210535
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@qknight what's the design of `cargo2nix` going to be? will it fully replace cargo and call rustc manually or will it just generate derivations that then use cargo?
