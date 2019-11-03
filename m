From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildLazyBinaries: init build support helper
Date: Sun, 03 Nov 2019 17:23:05 +0000
Message-ID: <71951.c549159374@nixpkgs.nixlore.dev>
In-Reply-To: <71951@nixpkgs.nixlore.dev>
References: <71951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71951#issuecomment-549159374
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like the idea! I had a similar project with lazy binding things a while back:

https://github.com/matthewbauer/omnix/blob/master/omnix.sh

I'm not sure how useful it is on its own though. Most commands and apps names are not going to be known ahead of time. You just want them lazily available. Something like nix-index or the command-not-found db would be necessary to get this working for all commands.
