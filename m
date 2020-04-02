From: "ArdaXi" <ArdaXi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Thu, 02 Apr 2020 20:08:03 +0000
Message-ID: <82920.c608076419@nixpkgs.nixlore.dev>
In-Reply-To: <82920@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#issuecomment-608076419
X-GitHub-Login: ArdaXi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm honestly quite impressed with this approach. It keeps the module from getting outdated if upstream defaults change, does the merging at build-time (rather than every time in the browser) and really… in this particular case using `eval` is entirely justified.

I hear you on a subsequent PR, that seems like a great idea, this one is getting a tad unwieldy as it is. Nice work!

It's getting a little late for me to do in-depth testing, I'll give it a shot tomorrow and report back.
