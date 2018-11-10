From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pgcli: 1.11.0 -> 2.0.0
Date: Sat, 10 Nov 2018 22:53:15 +0000
Message-ID: <49853.r173678136@nixpkgs.nixlore.dev>
In-Reply-To: <49853@nixpkgs.nixlore.dev>
References: <49853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49853#pullrequestreview-173678136
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I pushed onto your branch to disable remaining impure tests you seem to have missed (they are already disabled on `master`).

I checked the functionality of `xonsh`, `ptpython` and `pgcli` locally, all of them remained functional.
By default `prompt_tools` is still v1 ATM, so no further breakage is expected (confirmed by running `nix-review` locally). When all of the remaining applications are moved, v1 can be dropped entirely.

And thanks a lot for your effort of course :+1:

Reviewed-by: Ma27 <Ma27@users.noreply.github.com>
