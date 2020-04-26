From: "c00w" <c00w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide get rid of go 1.12
Date: Sun, 26 Apr 2020 02:03:58 +0000
Message-ID: <83253.c619467539@nixpkgs.nixlore.dev>
In-Reply-To: <83253@nixpkgs.nixlore.dev>
References: <83253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83253#issuecomment-619467539
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks :) AFAIK I don't have permission to merge, or talk to the bot, so someone needs to fix it.

The eval failure is actually a interesting bug in grahamcofborg, where if you delete a file, it fails. And since by design I'm deleting to go1.12 files, it gets hit.
