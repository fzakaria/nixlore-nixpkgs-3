From: "wd15" <wd15@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] python37Packages.starlette: 0.13 -> 0.12.9
Date: Thu, 27 Feb 2020 23:28:03 +0000
Message-ID: <81055.c592229886@nixpkgs.nixlore.dev>
In-Reply-To: <81055@nixpkgs.nixlore.dev>
References: <81055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81055#issuecomment-592229886
X-GitHub-Login: wd15
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> These packages are still broken master, why is this PR targeting relese-20.03?

Should I fix on master and then cherry-pick to release-20.03? I'm not sure how to handle this.

I might need to find a better way to handle this then degrading the version number.
