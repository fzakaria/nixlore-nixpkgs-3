From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update vdirsyncer (+ one dep), khard
Date: Thu, 21 Sep 2017 03:21:28 +0000
Message-ID: <29107.c331039975@nixpkgs.nixlore.dev>
In-Reply-To: <29107@nixpkgs.nixlore.dev>
References: <29107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29107#issuecomment-331039975
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Didn't see this PR and I had prepared one myself. Could you pick this hunk please https://github.com/teto/nixpkgs/commit/fcbbf45a6451ee27fa69deb857983a246179c510#diff-fa94f0db0527b004ae3809fa214083a0R27 ? I am afraid the locale might leak in a normal environement when it's only needed for the tests.
