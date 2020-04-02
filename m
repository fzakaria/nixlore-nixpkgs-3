From: "happy-river" <happy-river@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] Add Mastodon package and module
Date: Thu, 02 Apr 2020 18:03:29 +0000
Message-ID: <78810.c608015954@nixpkgs.nixlore.dev>
In-Reply-To: <78810@nixpkgs.nixlore.dev>
References: <78810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78810#issuecomment-608015954
X-GitHub-Login: happy-river
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> looks good, except we still need to ensure that the node package version follows semver (in case we're passing a git hash to the update script and not semver based tags)

I added another argument to the update script so you can now supply it with both a semver and a git hash, and I changed the documentation to use glitch-soc as an example of how to build a fork, showing the use of both arguments.
