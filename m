From: "jboyens" <jboyens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ladybird: 0-unstable-2026-11-01 -> 2026.51.1
Date: Tue, 24 Nov 2026 18:56:40 +0000
Message-ID: <584562.c7141370735@nixpkgs.nixlore.dev>
In-Reply-To: <584562@nixpkgs.nixlore.dev>
References: <584562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584562#issuecomment-7141370735
X-GitHub-Login: jboyens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261124185640.Q1oRrYSJJ96S1P9b4QXAtGrEIGYBaPoJ71Gph5pzjJo@z>

@schembriaiden Confirmed that the latest changes, when fully activated, has WebGL working out of the box.

Note: I used `pkgs.applyPatches` to apply the diff from this PR and get the latest version. If you have an existing SHA from a previous version of this patch, it will not be re-fetched unless you `lib.fakeHash` again.
