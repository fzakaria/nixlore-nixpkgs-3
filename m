From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] command-not-found: suggest nix-shell as well
Date: Tue, 07 Jul 2020 15:35:20 +0000
Message-ID: <74993.c654946796@nixpkgs.nixlore.dev>
In-Reply-To: <74993@nixpkgs.nixlore.dev>
References: <74993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74993#issuecomment-654946796
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like all improvements of command-not-found are stalled because there is a plan to replace it with nix-index (#39789).

I guess I should take that for a spin (as documented at https://github.com/bennofs/nix-index#usage-as-a-command-not-found-replacement) and if it seems nice port this PR to that tool.
