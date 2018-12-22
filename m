From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vdr: revisited version of https://github.com/NixOS/nixpkgs/pull/32050
Date: Sat, 22 Dec 2018 20:24:34 +0000
Message-ID: <52686.c449595641@nixpkgs.nixlore.dev>
In-Reply-To: <52686@nixpkgs.nixlore.dev>
References: <52686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52686#issuecomment-449595641
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes I got the very same error message.
Is there some volatile state that is stored in `/var/lib/vcr`? Otherwise it could be managed in `/etc/vcr` by nix itself? Apart from that, can you check wether I have broke something else in my pull request?
