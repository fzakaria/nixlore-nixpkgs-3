From: "LutzCle" <LutzCle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makemkv: 1.10.6 -> 1.10.7
Date: Sat, 21 Oct 2017 20:40:26 +0000
Message-ID: <30618.c338430919@nixpkgs.nixlore.dev>
In-Reply-To: <30618@nixpkgs.nixlore.dev>
References: <30618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30618#issuecomment-338430919
X-GitHub-Login: LutzCle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The commit seems to build, even on the failing build server. This tooks like a build server issue to me:

`The command "./maintainers/scripts/travis-nox-review-pr.sh nixpkgs-verify nixpkgs-manual nixpkgs-tarball nixpkgs-unstable" exited with 1.`
