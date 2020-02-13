From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: change fetchCargoTarball default to opt-out
Date: Thu, 13 Feb 2020 04:35:34 +0000
Message-ID: <79978.c585545945@nixpkgs.nixlore.dev>
In-Reply-To: <79978@nixpkgs.nixlore.dev>
References: <79978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79978#issuecomment-585545945
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice to see ofborg agrees this causes 0 rebuilds :)

CC @worldofpeace @disassembler once merged I'll backport this to 20.03, but doing so requires https://github.com/NixOS/nixpkgs/pull/79981 first (which has the implementation, defaulted to false, and the removeAttrs fixes to allow this PR to be a clean no-rebuild change).
