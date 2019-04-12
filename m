From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] HylaFAX: fix ModemGroup, also minor metadata updates
Date: Fri, 12 Apr 2019 00:47:01 +0000
Message-ID: <59081.c482393298@nixpkgs.nixlore.dev>
In-Reply-To: <59081@nixpkgs.nixlore.dev>
References: <59081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59081#issuecomment-482393298
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well currently the auto-update bot (@r-ryantm) at least only works for sha256, and all nix prefetching scripts output sha256 by default, so I think it might be better to keep using sha256. You don't need to replace the PR, you can just remove that commit with a `git rebase -i HEAD~4` or so
