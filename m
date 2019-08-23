From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: 1.9.1 -> 1.9.2
Date: Fri, 23 Aug 2019 09:40:28 +0000
Message-ID: <67292.c524248701@nixpkgs.nixlore.dev>
In-Reply-To: <67292@nixpkgs.nixlore.dev>
References: <67292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67292#issuecomment-524248701
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kolaente We usually do a cherry pick of the commit implementing the change rather than the merge commit.

That would be `git cherry-pick -x 3ddb1a09fc7c8ba6472814d18822eb3c7604a778` -- that commit 3ddb1a09fc7c8ba6472814d18822eb3c7604a778 is your original change.
