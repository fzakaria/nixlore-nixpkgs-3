From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNU radio 3.8 update meta issue
Date: Fri, 17 Jul 2020 16:05:32 +0000
Message-ID: <82263.c660191537@nixpkgs.nixlore.dev>
In-Reply-To: <82263@nixpkgs.nixlore.dev>
References: <82263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82263#issuecomment-660191537
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andrew-d thanks for the encouragement. My goal is to rewrite an expression for GNU radio 3.8 that will be even nicer to look at compared to what I did in https://github.com/NixOS/nixpkgs/pull/84401 . I'm (not actively) working on it here:

https://github.com/doronbehar/nixpkgs/blob/gnuradio-rewrite/pkgs/applications/radio/gnuradio/default.nix

And it's not ready yet. Feel free to open a PR to my fork against the `gnuradio-rewrite` branch if you'd like to collaborate on this, or open your own. Perhaps we shouldn't strive to write 1 expression that will fit both 3.7 and 3.8, but the only thing that's important to me is to have that features attrset that will smartly manage all inputs that are needed by all features. The inspiration is by mpd's expression: https://github.com/NixOS/nixpkgs/blob/b6eca9a2afa143bcbee3b4ae1bdc13993bc71784/pkgs/servers/mpd/default.nix
