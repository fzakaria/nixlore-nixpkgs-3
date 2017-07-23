From: "alecmev" <alecmev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unstable channel is severely outdated
Date: Sun, 23 Jul 2017 21:33:32 +0000
Message-ID: <27502.c317283766@nixpkgs.nixlore.dev>
In-Reply-To: <27502@nixpkgs.nixlore.dev>
References: <27502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27502#issuecomment-317283766
X-GitHub-Login: alecmev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm The channel is *unstable* after all, so it's understandable for it to be unstable, but I have a feeling that there's a non-negligible amount of people using NixOS as a rolling release distro, like myself, and it would be nice if there was a channel we could rely on (unstable fulfills that role well enough, except for the occasional testing accidents).

Semi-off-topic: Theoretically, I could be content with a stable channel, but in practice it just meant twice the amount of troubleshooting and maintenance (been on 16.09 for 1-2 months, when I was starting out with Nix, and I kept stumbling into things which were broken/missing on stable, and fixed on unstable, and my `configuration.nix` was borrowing so much from the master, that I just eventually gave up).
