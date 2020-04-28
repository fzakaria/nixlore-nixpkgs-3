From: "nuxeh" <nuxeh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thelounge: Set THELOUNGE_HOME environment variable
Date: Tue, 28 Apr 2020 02:06:45 +0000
Message-ID: <70318.c620333279@nixpkgs.nixlore.dev>
In-Reply-To: <70318@nixpkgs.nixlore.dev>
References: <70318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70318#issuecomment-620333279
X-GitHub-Login: nuxeh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At the time I was somewhat doubtful of my own aptitude for implementing or testing it, I personally haven't written a line of Javascript in a long time.

Also it's my instinct that this solution is slightly more error-prone (especially going forwards, it may need to be maintained) than simply setting an environment variable, which doesn't seem to be too much of an issue? It'll only be present when the lounge is installed after all, and is fairly well namespaced as `THELOUNGE_HOME`. I don't really know the conventions of Nix for this sort of thing, however.

It is something that would be nice to have a fix for, certainly. I could look at it at some point.
