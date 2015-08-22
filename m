From: "ryantrinkle" <ryantrinkle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghcjs does not build on NixOS unstable (15.08pre67312.2c933ad)
Date: Sat, 22 Aug 2015 00:28:47 +0000
Message-ID: <9328.c133598461@nixpkgs.nixlore.dev>
In-Reply-To: <9328@nixpkgs.nixlore.dev>
References: <9328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9328#issuecomment-133598461
X-GitHub-Login: ryantrinkle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@anderspapitto The portions that are used by ryantrinkle/try-reflex:master should always be in the cache (for darwin-64, linux-64, and linux-32).  Master is usually a bit behind the head.  The develop and ghcjs-improved-base branches track the heads much more closely, and will usually have most things cached for linux-64, so at most you will need to rebuild a few things here or there.  If you ever want me to update the cache, feel free to get in touch on IRC (ryantrinkle on irc.freenode.net) or by email (ryan.trinkle@gmail.com).
