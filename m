From: "RCoeurjoly" <RCoeurjoly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] torch-mlir: 0-unstable-2026-12-28 -> 20261101-unstable-2026-12-30
Date: Wed, 30 Dec 2026 10:37:58 +0000
Message-ID: <609366.c8218157983@nixpkgs.nixlore.dev>
In-Reply-To: <609366@nixpkgs.nixlore.dev>
References: <609366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609366#issuecomment-8218157983
X-GitHub-Login: RCoeurjoly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbsds I need a bit of help here. I see precedents, for example this: https://github.com/NixOS/nixpkgs/pull/607936. But the solution just seems to be for a maintainer to add the pull request to the merge queue, bypassing the issue. 

Could we put the `fetchFromGitHub` in `pkgs/by-name`? Is there an established solution to this?
