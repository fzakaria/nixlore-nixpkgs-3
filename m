From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] qui: clean up, add connor-grady as maintainer
Date: Tue, 22 Dec 2026 09:22:19 +0000
Message-ID: <605759.c7945196776@nixpkgs.nixlore.dev>
In-Reply-To: <605759@nixpkgs.nixlore.dev>
References: <605759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605759#issuecomment-7945196776
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-605759-to-release-26.11 origin/release-26.11
cd .worktree/backport-605759-to-release-26.11
git switch --create backport-605759-to-release-26.11
git cherry-pick -x 43f62b6cd1e4d6da193cdd5061639d45df422c90 51d196e5218249cdb26bbe7dd5aad2fc535b593d dc3f0066dc9eacae52d4bfa7f7b8487a7ed2cc13 c616331d32e6ebcc326602c1ac37298087cc8daf 88b0cd4084e37b81a59e6f9ba3b2e5536d20f148 1db3166974947b359afc441df162e6df9df0f336 235b7774cc4f508fb8faaae06747e9fc50ff3376 7bb7ac69be55c4a1a3ee0f8393afd5944c7ae724 f0c7f979884db1a5a17fbe601c888295f1c2573f eb8664d6b44a7169ad7cacc30e1321b6d57a37ef fb596456ad56d951fb89bd36bc7044b72803758c 599f1f79d1632a5862f7632dcaa3d2e4cf7f58a9 7c42894255a18c1cc231983609f3779466ad3333 ed30ffe2532b23dd032d7c362a0d6d146c7f4254 503b38b177908682b0fa8edcf4858a967fcf0a91 5d9cb78ebe871f731a9dded23301b06550590be6 9d13a599ba4958fd1a3eb6151a27a0218b3a228a 6292debe905713f19b236cd4d020109f21f0eebf
```
