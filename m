From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radare2: 3.3.0 -> 3.4.1
Date: Mon, 08 Apr 2019 21:41:33 +0000
Message-ID: <59004.c481019065@nixpkgs.nixlore.dev>
In-Reply-To: <59004@nixpkgs.nixlore.dev>
References: <59004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59004#issuecomment-481019065
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having the same result (but for `radare2`, not cutter) - wanting to download `capstone-4.0.1.tar.gz`, which it already has. Possibly the removal of the "curl nop" in `postPatch` was a bit over-optimistic.
