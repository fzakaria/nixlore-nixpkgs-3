From: "mrobbetts" <mrobbetts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ntp-4.2.8p9 fails to build against libressl
Date: Thu, 01 Dec 2016 21:52:33 +0000
Message-ID: <20843.c264306903@nixpkgs.nixlore.dev>
In-Reply-To: <20843@nixpkgs.nixlore.dev>
References: <20843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20843#issuecomment-264306903
X-GitHub-Login: mrobbetts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm, I was being a little throwaway there; just, most of my recent problems have been due to the fact that I use grsecurity in some way -- not necessarily that the enhanced security prevents things from working, but that the grsec module/infrastructure has odd problems from time to time (e.g. see #20490).

Perhaps it's nothing to do with this, of course, but it seems like something other people would have reported already, otherwise...

Anyhow, I don't see anything from grsecurity in my dmesg that doesn't look informational (mostly about mounts and unmounts due to `nixos-rebuild`)
