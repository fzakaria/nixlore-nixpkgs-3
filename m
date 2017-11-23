From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Automatic upgrade kernel-panic'ed NixOS
Date: Thu, 23 Nov 2017 21:27:27 +0000
Message-ID: <31985.c346699565@nixpkgs.nixlore.dev>
In-Reply-To: <31985@nixpkgs.nixlore.dev>
References: <31985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31985#issuecomment-346699565
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To me, this indicates that the feature (panic on `BUG()`) works as expected :) It seems infeasible to deduce what triggered the invalid memory use in the kernel from the journal output. I think that is an upstream issue, really.
