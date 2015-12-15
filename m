From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix the bash patch 42 hash as it change upstream
Date: Tue, 15 Dec 2015 20:15:03 +0000
Message-ID: <11751.c164884098@nixpkgs.nixlore.dev>
In-Reply-To: <11751@nixpkgs.nixlore.dev>
References: <11751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11751#issuecomment-164884098
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thedebugger eh, I appreciate you (and the others) taking the initiative to fix it. I think it's something the community needs to be more resilient to.

Perhaps by auto-mirroring all fixed-input sources (smaller than X) to the nixos.org binary cache server? Unfortunately then we stop noticing if we have a broken source, so we'd need some combination of a mirroring scheme plus a notification mechanism that upstream changed/disappeared.
