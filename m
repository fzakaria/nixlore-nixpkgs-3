From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvswitch: add upstream kernel system test suite
Date: Thu, 17 Dec 2026 03:10:52 +0000
Message-ID: <603483.c7793657683@nixpkgs.nixlore.dev>
In-Reply-To: <603483@nixpkgs.nixlore.dev>
References: <603483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603483#issuecomment-7793657683
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Normally nixos tests go in nixos/tests. Adding them there also forces hydra to build them. Any reason we're putting this in the package only?
