From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ipykernel: fix build on darwin
Date: Wed, 26 Feb 2020 05:50:35 +0000
Message-ID: <80940.c591252645@nixpkgs.nixlore.dev>
In-Reply-To: <80940@nixpkgs.nixlore.dev>
References: <80940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80940#issuecomment-591252645
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the 2 commits should probably be squashed

Done!

> nixpkgs doesn't have a python3.4 interpreter, so the disable change is largely a "noop"

Yes, I thought of it like more of a declaration. I updated the commit to remove the condition instead of updating it.
