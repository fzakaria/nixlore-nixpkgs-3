From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] devilutionx: unstable-2019-07-28 -> 0.5.0
Date: Fri, 18 Oct 2019 20:22:09 +0000
Message-ID: <70971.c543924926@nixpkgs.nixlore.dev>
In-Reply-To: <70971@nixpkgs.nixlore.dev>
References: <70971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70971#issuecomment-543924926
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@karolchmist alright. Too bad, but we don't have the hardware so if someone wants `darwin` support they'll have to add themselves to the maintainers list I guess.

Can you please format your commit messages as per nixpkgs standard? As in:
- `devilutionx: unstable-2019-07-28 -> 0.5.0`
- `devilutionx: Remove darwin platform due to build errors`
- `devilutionx: Remove hardeningDisable = [ "format" ] `

Or squash all commits into:
- `devilutionx: unstable-2019-07-28 -> 0.5.0`

Thanks!
