From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: update
Date: Sat, 13 Jul 2019 11:10:24 +0000
Message-ID: <64696.c511113514@nixpkgs.nixlore.dev>
In-Reply-To: <64696@nixpkgs.nixlore.dev>
References: <64696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64696#issuecomment-511113514
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!

> not sure how to really test vim plugins :(

Since they are all updated at once, its pretty much infeasible to test every one of them. Luckily there usually isn't any compilation involved and they are developed with "latest master is always shippable" in mind, so breakage is uncommon. What I usually do is `nix-review` and rebuilding my own system with the branch.

Would be nice to have some automated testing for vim packages, but that would probably be a lot of work.
