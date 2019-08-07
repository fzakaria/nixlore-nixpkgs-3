From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deluge: 1.1.11 -> 2.0.3
Date: Wed, 07 Aug 2019 22:39:20 +0000
Message-ID: <64542.c519294274@nixpkgs.nixlore.dev>
In-Reply-To: <64542@nixpkgs.nixlore.dev>
References: <64542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64542#issuecomment-519294274
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah agreed with @petabyteboy 

I also just heard that Deluge 2 apparently performs auto-migration of its state, so you can't easily downgrade again. So this should definitely be separate from v1 for a while

Ping @bricewge for maybe some help with getting the NixOS module to work
