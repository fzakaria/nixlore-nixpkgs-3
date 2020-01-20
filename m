From: "antoinerg" <antoinerg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.dash: init at 1.8.0
Date: Mon, 20 Jan 2020 16:03:14 +0000
Message-ID: <77837.c576336987@nixpkgs.nixlore.dev>
In-Reply-To: <77837@nixpkgs.nixlore.dev>
References: <77837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77837#issuecomment-576336987
X-GitHub-Login: antoinerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> EDIT: However, unit tests are a much better measure to ensure the packages are internally correct and usable.

With https://github.com/NixOS/nixpkgs/pull/77837/commits/9cd2e230f3b0cb203759ef612d6fc5d1a4c9e160, it now runs a few unit tests. I skipped the ones that require browsers. All those tests are run upstream prior to a release. I hope this is good enough @jonringer !
