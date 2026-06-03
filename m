From: "venu-dhannoju" <venu-dhannoju@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP agda: Add libraries semi-automatically from package-index
Date: Wed, 03 Jun 2026 09:00:30 +0000
Message-ID: <87903.c4610697226@nixpkgs.nixlore.dev>
In-Reply-To: <87903@nixpkgs.nixlore.dev>
References: <87903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87903#issuecomment-4610697226
X-GitHub-Login: venu-dhannoju
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the discussion, it looks like the original implementation ran into the import-from-derivation limitation and the agreed direction was to switch to an update/generation script instead.

Is this PR still intended to move forward, or has the work been superseded by another approach? Given the current merge conflicts and age of the branch, it may make sense to either refresh the implementation based on the update-script approach or close this draft in favor of a new PR.
