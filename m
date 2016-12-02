From: "mrobbetts" <mrobbetts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ntp-4.2.8p9 fails to build against libressl
Date: Fri, 02 Dec 2016 01:19:27 +0000
Message-ID: <20843.c264346618@nixpkgs.nixlore.dev>
In-Reply-To: <20843@nixpkgs.nixlore.dev>
References: <20843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20843#issuecomment-264346618
X-GitHub-Login: mrobbetts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This system actually builds a lot of its packages from scratch. Not all, but many. I've assumed that something about my configuration changes some low-level hash and the effect ripples through. Could it be the non-usual location for my nixpkgs clone, or something like that?

Things generally work fine though, and errors I get are reproducible by others.
