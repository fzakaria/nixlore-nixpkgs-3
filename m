From: "michaeladler" <michaeladler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcouchbase: use cmake instead of automake
Date: Tue, 04 Aug 2015 08:52:30 +0000
Message-ID: <9074.c127530017@nixpkgs.nixlore.dev>
In-Reply-To: <9074@nixpkgs.nixlore.dev>
References: <9074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9074#issuecomment-127530017
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, turned out that I hadn't actually tested the commit because I had an override for libcouchbase in ~/.nixpkgs. Mea culpa. I had to upgrade the libcouchbase version as well but considering that 2.4.4 is from November 2014, I think that's a good thing anyway: there have been many important fixes and the API seems to have remained backwards compatible.
