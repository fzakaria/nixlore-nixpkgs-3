From: "YordiLorenzo" <YordiLorenzo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hbkit: init at 0.5.4
Date: Mon, 09 Nov 2026 14:40:24 +0000
Message-ID: <550225.c6742806190@nixpkgs.nixlore.dev>
In-Reply-To: <550225@nixpkgs.nixlore.dev>
References: <550225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550225#issuecomment-6742806190
X-GitHub-Login: YordiLorenzo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261109144024.T7BaLijmG1tFomdWHY23No4cOrlwO3yxSkejggCJJoc@z>

Rebased on current master and updated to 0.5.1. 0.5.0 adds reading any backup version, and 0.5.1 makes the test suite run inside build sandboxes. A new `preCheck` also lets the extraction tests run in `pytestCheckPhase` (152 passed). Built on aarch64-linux; details are in the description.

@gaelj, would you mind re-approving? Your approval was on 0.4.3.

@SuperSandro2000, this has been approved since August and is only waiting on a committer. Could you take a look when you have a moment? Thanks!

Disclosure per the automation/AI policy: this update and this comment were prepared with Claude Code (claude-opus-5-5).
