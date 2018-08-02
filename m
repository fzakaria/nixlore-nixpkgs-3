From: "ngortheone" <ngortheone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix broken packges that do not build
Date: Thu, 02 Aug 2018 19:56:23 +0000
Message-ID: <44378.c410048717@nixpkgs.nixlore.dev>
In-Reply-To: <44378@nixpkgs.nixlore.dev>
References: <44378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44378#issuecomment-410048717
X-GitHub-Login: ngortheone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xeji the problem is that it is quite tedious to track all commits that affected these packages. For example there were commits that touched all packages (like https://github.com/NixOS/nixpkgs/commit/52f53c69ce6dbc5538f7e4cd22f9d93baf1f64a2)

Cherry-picking that will not make tracking changes easier. I can definitely split this into 3 different PRs, but I am not sure whether it will be possible to do `git cherry-pick -x` for them
