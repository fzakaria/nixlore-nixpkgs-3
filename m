From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "pari: 2.11.2 -> 2.11.3"
Date: Wed, 11 Mar 2020 11:05:39 +0000
Message-ID: <82311.c597570893@nixpkgs.nixlore.dev>
In-Reply-To: <82311@nixpkgs.nixlore.dev>
References: <82311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82311#issuecomment-597570893
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like they already verified the new results and created a patch for arch linux (see the trac ticket). I think we can trust the arch guy to know what he is doing, so we should just adopt that patch directly instead: https://github.com/NixOS/nixpkgs/pull/82311
