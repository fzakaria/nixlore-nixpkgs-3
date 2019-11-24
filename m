From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osquery: remove
Date: Sun, 24 Nov 2019 22:54:17 +0000
Message-ID: <74081.r321992994@nixpkgs.nixlore.dev>
In-Reply-To: <74081@nixpkgs.nixlore.dev>
References: <74081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74081#pullrequestreview-321992994
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I don't use `osquery` anymore. I tried to look into this several times, but the build system is pretty complex (also due to our cmake-related patches for osquery).

I don't have the time and motivation atm to fix this, so if noone else steps up, I'd be fine with removing it.

Reviewed-by: Ma27 <Ma27@users.noreply.github.com>
