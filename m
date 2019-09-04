From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deluge: 1.1.11 -> 2.0.3
Date: Wed, 04 Sep 2019 08:22:43 +0000
Message-ID: <64542.c527797206@nixpkgs.nixlore.dev>
In-Reply-To: <64542@nixpkgs.nixlore.dev>
References: <64542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64542#issuecomment-527797206
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Quite a few of the trackers I'm using haven't whitelisted the new version yet
> 
> This might be off-topic, but do you know how that happens @petabyteboy? Is it similar to the user-agent in a browser or is there something else going on?

Yes, the client sends a 20 byte peer id containing implementation and version information: http://www.bittorrent.org/beps/bep_0020.html
