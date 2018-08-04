From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] b2sum: init at 20160619
Date: Sat, 04 Aug 2018 19:35:33 +0000
Message-ID: <44459.c410472724@nixpkgs.nixlore.dev>
In-Reply-To: <44459@nixpkgs.nixlore.dev>
References: <44459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44459#issuecomment-410472724
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understand your arguments and agree with them for the most part, just not your conclusion.

Nixpkgs has always been very friendly to new packages, we regularly accept packages with virtually no users, or packages that have better counterparts. The policy so far was to let the end-user make the decision, and just be a collection of build instructions with nearly no moderation. 

Since this is a different implementation of `b2sum`, one that is created by BLAKE2 upstream, and is different in its capabilities (algorithms) and dependencies from the rest, I don't think we can decline it without reconsidering acceptance policy at larger scale.
