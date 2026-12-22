From: "nolith" <nolith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ds4: init at 0-unstable-2026-09-16
Date: Tue, 22 Dec 2026 20:17:21 +0000
Message-ID: <565378.c7966193193@nixpkgs.nixlore.dev>
In-Reply-To: <565378@nixpkgs.nixlore.dev>
References: <565378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565378#issuecomment-7966193193
X-GitHub-Login: nolith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@asosnovsky I meant that each commit should represent a logical unit of change, rather than grouping all review feedback into a single commit. For example, changes to package.nix should be folded into the package commit, while changes to the NixOS module should go into the module commit.

This is also what the Nixpkgs commit conventions recommend. Your latest history looks good to me!
