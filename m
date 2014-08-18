From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Adom-1.20 (rogue-like game)
Date: Mon, 18 Aug 2014 14:31:06 +0000
Message-ID: <3301.c52500139@nixpkgs.nixlore.dev>
In-Reply-To: <3301@nixpkgs.nixlore.dev>
References: <3301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3301#issuecomment-52500139
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried adding --user-agent to fetchurl (as in the andagii font), but that didn't work, so I resorted to plowshare with hand-coded fixed-output derivation.

With added shebang and other minor fixes, I pushed to master. (It starts fine for me.)
