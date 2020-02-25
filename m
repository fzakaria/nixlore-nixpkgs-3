From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ipykernel: fix build on darwin
Date: Tue, 25 Feb 2020 20:43:15 +0000
Message-ID: <80940.r364433748@nixpkgs.nixlore.dev>
In-Reply-To: <80940@nixpkgs.nixlore.dev>
References: <80940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80940#pullrequestreview-364433748
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the 2 commits should probably be squashed

nixpkgs doesn't have a python3.4 interpreter, so the disable change is largely a "noop"
