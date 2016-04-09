From: "mpscholten" <mpscholten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factorio: 0.12.28 -> 0.12.29
Date: Sat, 09 Apr 2016 23:25:58 +0000
Message-ID: <14565.c207876979@nixpkgs.nixlore.dev>
In-Reply-To: <14565@nixpkgs.nixlore.dev>
References: <14565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14565#issuecomment-207876979
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also first thought this package was headless, but later, after already running it as a server it turned out it was not.

> When I get the chance I'll take a stab at making a similar factorio-server package.

I was already working on this a few weeks ago, but didn't clean up the code yet (@Baughn suggested to share the setup script between the two packages because it's mostly the same, this is the main thing still to do). [You can find it here, in case you'd like to build on top of it](https://github.com/mpscholten/nixpkgs/commit/a635d5acb90e35ff71bd8462b97018eda6af61c8).
