From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adminer: 6.3.1 -> 6.3.4
Date: Sat, 12 Dec 2026 22:47:53 +0000
Message-ID: <600033.c7661420021@nixpkgs.nixlore.dev>
In-Reply-To: <600033@nixpkgs.nixlore.dev>
References: <600033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600033#issuecomment-7661420021
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212224753.IHYeWFhsDVhDbFCJCu__4IXMPG6-ZagUotX34Ne9iSU@z>

our backports are cherry-picks, so you can't just backport a new version bump. you need to backport all intermediate bumps too, unless you explicitly go out of your way to skip intermediate versions. so no harm in backporting this update as well, but you'd have to also backport the previous updates.

i don't see any issues with this PR, you'll just need someone to review it. preferably one of the maintainers who are familiar with this package.
