From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyperrogue: init at 10.4j
Date: Tue, 10 Jul 2018 21:28:03 +0000
Message-ID: <43302.r136016113@nixpkgs.nixlore.dev>
In-Reply-To: <43302@nixpkgs.nixlore.dev>
References: <43302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43302#pullrequestreview-136016113
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The version format is fine.
You need to manually add the header path because headers are not in `/include` but in `include/SDL`.
LGTM otherwise.
