From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] inTreeCargoUpdater: init, use for Rust packages with in-tree source
Date: Sat, 02 Jan 2027 10:20:57 +0000
Message-ID: <607971.c8304635313@nixpkgs.nixlore.dev>
In-Reply-To: <607971@nixpkgs.nixlore.dev>
References: <607971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607971#issuecomment-8304635313
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not quite a fan of how `nix-update` does the version stuff and wow I hate Bash but lgtm in principle.

Yeah I agree. I could rewrite this in python instead and it would probably be a lot easier to read. 

I just picked bash as a kind of "nixpkgs default", and didn't really think about it much.
