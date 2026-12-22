From: "neolouker" <neolouker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clamui: init at 0.6.2-unstable-2026-12-21
Date: Tue, 22 Dec 2026 18:26:27 +0000
Message-ID: <605463.c7962699650@nixpkgs.nixlore.dev>
In-Reply-To: <605463@nixpkgs.nixlore.dev>
References: <605463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605463#issuecomment-7962699650
X-GitHub-Login: neolouker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good to me overall, everything worked fine during testing. 
Just one thing: 
```nix
__structuredAttrs = true;
```
 is missing.
