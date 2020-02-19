From: "clkamp" <clkamp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsmasq: fix build with recent kernel
Date: Wed, 19 Feb 2020 13:41:53 +0000
Message-ID: <80531.c588236222@nixpkgs.nixlore.dev>
In-Reply-To: <80531@nixpkgs.nixlore.dev>
References: <80531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80531#issuecomment-588236222
X-GitHub-Login: clkamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't test it, but it should because the added patch (from upstream) just imports an additional header which was already there in previous kernel versions.
