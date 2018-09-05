From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] statsd: mark broken, disable nixos test
Date: Wed, 05 Sep 2018 12:59:51 +0000
Message-ID: <46097.r152481504@nixpkgs.nixlore.dev>
In-Reply-To: <46097@nixpkgs.nixlore.dev>
References: <46097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46097#pullrequestreview-152481504
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I think this is the right approach. We can keep the infrastructure in place but commented out until we can try and shoehorn eg.  https://github.com/bitly/statsdaemon in. I don't think it should be hard.

Reviewed-by: srhb <srhb@users.noreply.github.com>
