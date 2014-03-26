From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add rakudo & rakudo-star
Date: Wed, 26 Mar 2014 21:30:09 +0000
Message-ID: <2026.c38742459@nixpkgs.nixlore.dev>
In-Reply-To: <2026@nixpkgs.nixlore.dev>
References: <2026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2026#issuecomment-38742459
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds interesting!

One nitpick: I think it'd be more like the rest of nixpkgs if the "star" option was changed to "useStar" (or withStar, supportStar etc.). That way it easier to see that this is an option instead of an ordinary package dependency.
