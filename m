From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] electron_{43,44,45}: updates
Date: Tue, 22 Dec 2026 13:38:02 +0000
Message-ID: <604736.c7953025510@nixpkgs.nixlore.dev>
In-Reply-To: <604736@nixpkgs.nixlore.dev>
References: <604736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604736#issuecomment-7953025510
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-604736-to-release-26.05 origin/release-26.05
cd .worktree/backport-604736-to-release-26.05
git switch --create backport-604736-to-release-26.05
git cherry-pick -x 8ded720b5d82fae3f5bbfe00eece902e099efd55 62e31b29b824d4eb0b694985338fdff6f022ba18 cf3674ef4829b96aa4980d99b1c9204816f62496 8d8cf6b1b17af9726070d7aa83d7bfdc8e9919c7 fe7b393f966db4556bb0085d66deca0582b2d006 6815e0965d90301e173edf57ac463a5fb897cfae 04d67d823d409592f64cf973fbf588cb7f502986 71e5629eec1decfec67142b4876a117195f84199 d600bd352ca66d8f6aca9d418d50fd3d01745acd 287998225e1c18a1f8bca47407ba667d9e472249
```
