From: "rht" <rht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zcash: Add libsnark to stop build failures
Date: Thu, 12 Sep 2019 11:41:20 +0000
Message-ID: <68535.c530786867@nixpkgs.nixlore.dev>
In-Reply-To: <68535@nixpkgs.nixlore.dev>
References: <68535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68535#issuecomment-530786867
X-GitHub-Login: rht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@craigem what is the error specifically? The current master buiilds just fine on my machine, and zcashd runs without error. Is it perhaps required by the tests (since it is profiling.hpp after all)?
