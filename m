From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-installer: retry setting password on mismatch
Date: Tue, 13 Aug 2019 19:21:33 +0000
Message-ID: <34058.c520972108@nixpkgs.nixlore.dev>
In-Reply-To: <34058@nixpkgs.nixlore.dev>
References: <34058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34058#issuecomment-520972108
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works like a charm, thank you!

I've integrated your changes. Instead of moving my branch-reference to your commit, I've merged the current master and used yours as a resolution. Now you're the merge author. Checked the diff with the current master, looks fine to me, nothing overwritten. If you diff the file, it should be exactly the same, but IMHO this better reflects attribution and history. Also, the maintainers know who to `$(git blame)` now. :smile: I hope this is okay with you.

I'd cc maintainers @edolstra and @Ma27 as they've both significantly contributed to the relevant parts of the script.
