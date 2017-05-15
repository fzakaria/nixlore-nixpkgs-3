From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix git annex: fix sha256 hash
Date: Mon, 15 May 2017 10:01:57 +0000
Message-ID: <25758.c301431663@nixpkgs.nixlore.dev>
In-Reply-To: <25758@nixpkgs.nixlore.dev>
References: <25758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25758#issuecomment-301431663
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@changlinli, no, modifying `hackage-packages.nix` manually is not okay and it's no solution to anything because the file will be overwritten by the automatic generator every few days. That's the very reason why that override for git-annex exists in the first place, because we cannot auto-generate a proper version.
