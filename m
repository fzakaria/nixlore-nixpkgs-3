From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich: 3.4.3 -> 4.0.0
Date: Wed, 16 Dec 2026 19:28:04 +0000
Message-ID: <603364.c7783036614@nixpkgs.nixlore.dev>
In-Reply-To: <603364@nixpkgs.nixlore.dev>
References: <603364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603364#issuecomment-7783036614
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216192804.Rc_yM4xuLB8i-Gb4kxhi8kxCDXiGrAaQ8eYJAYBckTI@z>

> Perhaps we can force certain options such as disabling the update checker even when no declarative configuration is given.

Let's do so. There should be no need to default `settings` to `null` any longer.
Btw, do you know if there's a way not to take any settings from the DB?
