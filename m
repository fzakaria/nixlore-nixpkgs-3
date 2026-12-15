From: "DaGenix" <DaGenix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fireperf: init at 0.3.0
Date: Tue, 15 Dec 2026 04:17:32 +0000
Message-ID: <594448.c7723249538@nixpkgs.nixlore.dev>
In-Reply-To: <594448@nixpkgs.nixlore.dev>
References: <594448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594448#issuecomment-7723249538
X-GitHub-Login: DaGenix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I previously opened #593361. Now that I've seen this PR, i've updated my PR with some improvements from this PR. Some comments on this PR:

* This PR is building without liburing which means that fireperf doesn't have uring support which I think is desireable
* `nix-update-script` doesn't seem to work to find updates since the source is hosted at a location that nix-update doesn't support.
