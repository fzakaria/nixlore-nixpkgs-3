From: "c00w" <c00w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blockbook: 0.3.2 -> 0.3.3
Date: Fri, 08 May 2020 02:56:30 +0000
Message-ID: <86957.c625602008@nixpkgs.nixlore.dev>
In-Reply-To: <86957@nixpkgs.nixlore.dev>
References: <86957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86957#issuecomment-625602008
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@1000101 - try
https://github.com/c00w/nixpkgs/commit/2740f81aee2e6e49311709c1e20a2e31bb88e6c6

should be usable with 
```
https://github.com/c00w/nixpkgs.git c00w
cd c00w
git checkout blockbook
nix-build default.nix -A blockbook
```

I can confirm it builds on my machine, but not much else.
