From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] theano: init at 0.8.1
Date: Mon, 25 Apr 2016 16:35:48 +0000
Message-ID: <14605.c214432010@nixpkgs.nixlore.dev>
In-Reply-To: <14605@nixpkgs.nixlore.dev>
References: <14605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14605#issuecomment-214432010
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I've switched to numpy.blas, and the tests still seem to work.  Let me know if you'd prefer this commit squashed.

I guess we can revisit whether to change `blas` to a `buildInput` once the same is done for `numpy` and `scipy` (is there an issue/PR to refer to yet?).
