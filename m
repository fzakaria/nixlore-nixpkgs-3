From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux-hardkernel: Init at 4.14.47-139
Date: Thu, 16 Aug 2018 11:33:52 +0000
Message-ID: <41782.c413515313@nixpkgs.nixlore.dev>
In-Reply-To: <41782@nixpkgs.nixlore.dev>
References: <41782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41782#issuecomment-413515313
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also something like `extraMeta.platforms` would be better because then also `nix-review` does not attempt to build it.
