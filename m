From: "paumr" <paumr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Update hans to version 2.0.0 and harden the module
Date: Thu, 17 Dec 2026 16:54:39 +0000
Message-ID: <602901.r6394457636@nixpkgs.nixlore.dev>
In-Reply-To: <602901@nixpkgs.nixlore.dev>
References: <602901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602901#pullrequestreview-6394457636
X-GitHub-Login: paumr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217165439.OZHJk7Lu_h_CrnaqQtoJPV7UV2B5pXlhHDZIgy2KQOY@z>

Changes requested.

Hi,

first of all: thanks for your contribution (and for picking up the nix maintenance of your own tool!).

some of my comments are nits - feel free to ignore them.

General note regarding nix contributions:
As you could see the CI was not happy about your merge commit: https://github.com/NixOS/nixpkgs/actions/runs/49899509687/job/153782533243?pr=602901

It would be nice if you could remove the merge commit & rebase on the current master.
