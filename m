From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] scylladb: init at 3.0.5
Date: Fri, 09 Aug 2019 18:25:16 +0000
Message-ID: <61438.r273294126@nixpkgs.nixlore.dev>
In-Reply-To: <61438@nixpkgs.nixlore.dev>
References: <61438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61438#pullrequestreview-273294126
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commits are still a bit messed up. The first one is good, but the second one includes parts that should be in others. Each commit should be self-contained, this means for new packages this should include the addition in all-packages.nix.
