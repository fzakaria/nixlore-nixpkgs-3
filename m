From: "cko" <cko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arduino: 1.6.9 -> 1.6.12 (second try)
Date: Sun, 09 Oct 2016 10:59:13 +0000
Message-ID: <19335.c252479663@nixpkgs.nixlore.dev>
In-Reply-To: <19335@nixpkgs.nixlore.dev>
References: <19335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19335#issuecomment-252479663
X-GitHub-Login: cko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann you need to add `nix.useSandbox = true;` to your nixos configuration to enable a fully sandboxed build for this package.
