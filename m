From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: language package management tooling missing hashes
Date: Mon, 22 Jul 2019 18:16:04 +0000
Message-ID: <65275.c513895741@nixpkgs.nixlore.dev>
In-Reply-To: <65275@nixpkgs.nixlore.dev>
References: <65275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65275#issuecomment-513895741
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approach 2 (ab)uses fixed-output derivations. Why this might be a bad idea is described here: https://github.com/NixOS/nix/issues/2270
