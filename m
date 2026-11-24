From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] qt6: fix cross for most modules
Date: Tue, 24 Nov 2026 07:37:05 +0000
Message-ID: <550761.c7125185249@nixpkgs.nixlore.dev>
In-Reply-To: <550761@nixpkgs.nixlore.dev>
References: <550761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550761#issuecomment-7125185249
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261124073705.IRAsh63OsFFdtjEgOnbq0ntZEHOh5VB9uGdv1nBLw44@z>

> I think using hooks and adding the dependencies properly instead of using cmake flags would be better here.

The current situation is not too bad, and we can work on that later. These changes have been waiting for too long and without cross compilation working, it is hard to test whether the following PRs cause any cross compilation breakage:

- https://github.com/NixOS/nixpkgs/pull/533069
- https://github.com/NixOS/nixpkgs/pull/528151

See also other PRs like this one:

- https://github.com/NixOS/nixpkgs/pull/447041
- https://github.com/NixOS/nixpkgs/pull/561181

Another PR that I'm pretty sure depends on this PR:

- https://github.com/NixOS/nixpkgs/pull/526288
