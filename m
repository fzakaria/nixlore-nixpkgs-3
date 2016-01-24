From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-prefetch-git produces different store paths from fetchgit
Date: Sun, 24 Jan 2016 18:14:12 +0000
Message-ID: <6651.c174326410@nixpkgs.nixlore.dev>
In-Reply-To: <6651@nixpkgs.nixlore.dev>
References: <6651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6651#issuecomment-174326410
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin I got both versions (7bfa5a4542933a17262eca47d67a3de1aa877e6b and 35fe889927f2f50ba29c88f01d4f7dfb95cba5ca) I think the second-one is the nicest because it's still possible to infer what the derivation is based on it's name when looking at /nix/store. In exchange we have that heuristic that might not be 100% equivalent between nix and bash.
