From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] argp-standalone: init at 1.3
Date: Mon, 12 Nov 2018 23:50:42 +0000
Message-ID: <48738.r174141918@nixpkgs.nixlore.dev>
In-Reply-To: <48738@nixpkgs.nixlore.dev>
References: <48738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48738#pullrequestreview-174141918
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Doesn't build as-is on Linux, so don't add `platforms.linux`, but assuming it's mostly unneeded on Linux, as it is seems fine.

I don't have real experience with Darwin stuff, preferred to defer to someone in the know :).

Reviewed-by: samueldr <samueldr@users.noreply.github.com>
