From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wanderer: improve secrets handling
Date: Mon, 14 Dec 2026 10:21:47 +0000
Message-ID: <582248.c7695318464@nixpkgs.nixlore.dev>
In-Reply-To: <582248@nixpkgs.nixlore.dev>
References: <582248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582248#issuecomment-7695318464
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have migrated my config to this branch. Works great. Good move if there are new secrets at some point. I haven't yet contributed much, so that's probably the reason.

Great to hear.

Unfortunately, wanderer has been in nixpkgs for a while now, so I think we *do* need to properly handle old-style configs; I pushed a new version of this branch that should hopefully be enough for that.
