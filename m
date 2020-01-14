From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross compilation for perl fails, preventing cmake to be built (armv6l-unknown-linux-gnueabihf)
Date: Tue, 14 Jan 2020 23:25:39 +0000
Message-ID: <77699.c574421700@nixpkgs.nixlore.dev>
In-Reply-To: <77699@nixpkgs.nixlore.dev>
References: <77699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77699#issuecomment-574421700
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've found this commit 7aa6616d005d3995bc6c7fd933db318c3d2d1108 and applied it on top of the unstable branch. That seems to fix the issue.
