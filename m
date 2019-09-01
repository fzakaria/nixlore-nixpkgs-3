From: "vanschelven" <vanschelven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.grpcio-tools: fix undefined symbol error on armv6l
Date: Sun, 01 Sep 2019 18:55:38 +0000
Message-ID: <67808.r282356707@nixpkgs.nixlore.dev>
In-Reply-To: <67808@nixpkgs.nixlore.dev>
References: <67808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67808#pullrequestreview-282356707
X-GitHub-Login: vanschelven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me.

(Unchecked stuff ahead): looking at that stacktrace it almost looks like a bundled version of some protobuf implementation is what's doing the tripping-up here... which makes me wonder: how is the general state of affairs for the various protobuf-related libraries on armv6l ?

If the answer turns out to be "they don't work either", fixing them might be a separate PR.

Reviewed-by: vanschelven <vanschelven@users.noreply.github.com>
