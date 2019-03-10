From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnutar: unpacks from remote if filename contains colon / --force-local should be default
Date: Sun, 10 Mar 2019 16:40:06 +0000
Message-ID: <44213.c471321983@nixpkgs.nixlore.dev>
In-Reply-To: <44213@nixpkgs.nixlore.dev>
References: <44213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44213#issuecomment-471321983
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ivan Can you prepare that change? I suspect we might have to move bsdtar somewhere to avoid recursive dependencies (just a feeling).

I also not have a hydra but I often run "full" rebuilds to test changes I make. We can probably ask someone with hydra access to add a new jobset once we have a PR & branch ready.
