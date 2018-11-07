From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uriparser: 0.9.0 backport to 18.09
Date: Wed, 07 Nov 2018 02:06:14 +0000
Message-ID: <49586.r172315753@nixpkgs.nixlore.dev>
In-Reply-To: <49586@nixpkgs.nixlore.dev>
References: <49586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49586#pullrequestreview-172315753
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`uriparser` itself builds fine. AFAICT there's nothing depending on `uriparser`, which makes the security issue much less pressing.

The annoying amount of rebuilds seems to be entirely based on how `gtest` is used much more. Though picking a random sampling (`mumble` and `mxnet`) it seems to work right here.

(Approving before ofborg finishes building, chances are IMHO low it would fail on other platforms.)

Reviewed-by: samueldr <samueldr@users.noreply.github.com>
