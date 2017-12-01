From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: Use ruby 2.4
Date: Fri, 01 Dec 2017 06:45:36 +0000
Message-ID: <32191.c348415280@nixpkgs.nixlore.dev>
In-Reply-To: <32191@nixpkgs.nixlore.dev>
References: <32191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32191#issuecomment-348415280
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg But that doesn't solve the issue though. Since that would result in ruby 2.3 and leave the `vagrant` package broken until the default ruby is 2.4.

And sure, we could probably just run it on ruby 2.x whenever we build vagrant from source. But before that we need to track the version of ruby the gems are compiled for.
