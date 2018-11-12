From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Use closureInfo for building system tarballs and Docker container
Date: Mon, 12 Nov 2018 17:35:09 +0000
Message-ID: <49855.c437966671@nixpkgs.nixlore.dev>
In-Reply-To: <49855@nixpkgs.nixlore.dev>
References: <49855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49855#issuecomment-437966671
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it overlaps with #49414 since the PR #49414 simplifies the `dockerTools.buildImageWithNix` function which is not used in the context of this PR.
