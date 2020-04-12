From: "aij" <aij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sound broken in Firefox 72 (ALSA)
Date: Sun, 12 Apr 2020 12:06:00 +0000
Message-ID: <79310.c612604350@nixpkgs.nixlore.dev>
In-Reply-To: <79310@nixpkgs.nixlore.dev>
References: <79310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79310#issuecomment-612604350
X-GitHub-Login: aij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj Did you check that? It's been a while, but I thought I had verified that it still worked in 71.0, IIRC I had tracked it down to 40018e5987766639bda5fb97fe22396028e4e2bd.

In any case, I also concluded it's an upstream issue. I suspect it was caused by the `cubeb` upgrade that happened in that release, but I didn't track it down further.

I ended up installing pulseaudio since I care more about sound working in Firefox than elsewhere, and I didn't have time to dig into this more.

In any case, I would be more than happy to test a real fix.
