From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rabbit MQ management UI is not accessing when running with nixos 17.09 + docker 17.09
Date: Wed, 11 Oct 2017 22:26:29 +0000
Message-ID: <30289.c335966718@nixpkgs.nixlore.dev>
In-Reply-To: <30289@nixpkgs.nixlore.dev>
References: <30289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30289#issuecomment-335966718
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NeQuissimus: The reason why it says `file not found` is that `runInMachine` has been broken since a long time, but it I've fixed it in 20487112ed9cbc3fe0d5b92e0b861a7c09a33735.

Okay, thanks, that helps a lot, trying to get it working...

Btw. shouldn't `rabbitmq@sha256:bcdfca2f591e9d8e88d4002305b480b036e4b9a1ab26b517e853446f2d20b815` be enough?
