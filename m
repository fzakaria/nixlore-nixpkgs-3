From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvswitch: add upstream kernel system test suite
Date: Fri, 18 Dec 2026 14:45:44 +0000
Message-ID: <603483.c7843829564@nixpkgs.nixlore.dev>
In-Reply-To: <603483@nixpkgs.nixlore.dev>
References: <603483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603483#issuecomment-7843829564
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The benefits of colocating in nixos tests that I can see are:
- build history in hydra (so you can see when something broke)
- potentially more visible when dependencies change

That said, I don't have a strong opinion here. If you want to keep it here so it's manually run when updating, that's fine with me. 👍🏼
