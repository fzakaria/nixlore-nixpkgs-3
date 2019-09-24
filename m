From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel: build initrd and modules tree locally
Date: Tue, 24 Sep 2019 21:39:12 +0000
Message-ID: <69386.c534759589@nixpkgs.nixlore.dev>
In-Reply-To: <69386@nixpkgs.nixlore.dev>
References: <69386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69386#issuecomment-534759589
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure. For example, if I'm building a dozen systems worth, it is very worth it to me to build the initrds remotely. Especially since the initrds do take a good bit of resources to compute. I think typically the "prefer local" builds are much more trivial than an initrd.

Not a -1.
