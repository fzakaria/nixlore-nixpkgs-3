From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ipfs: workaround for upstream bug; other small fixes
Date: Mon, 18 Sep 2017 07:06:45 +0000
Message-ID: <29133.c330142662@nixpkgs.nixlore.dev>
In-Reply-To: <29133@nixpkgs.nixlore.dev>
References: <29133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29133#issuecomment-330142662
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, took me a while to get what you mean. Yeah, and I had mkIf not high up enough as well.

I've added your tests change (+ removal of "not yet" comments)  and rebased.
