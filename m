From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autogen: fix build reproducibility issues
Date: Thu, 27 Aug 2020 02:31:57 +0000
Message-ID: <66552.c681306865@nixpkgs.nixlore.dev>
In-Reply-To: <66552@nixpkgs.nixlore.dev>
References: <66552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66552#issuecomment-681306865
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still relevant according to r13y.com. Right now the only comments on this PR I don't really see as blockers (the timeout issue is theoretical, and the tar vs. GNU tar problem doesn't apply in the Nix build environment).
