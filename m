From: "happy-river" <happy-river@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] Add Mastodon package and module
Date: Tue, 31 Mar 2020 23:44:11 +0000
Message-ID: <78810.c606944353@nixpkgs.nixlore.dev>
In-Reply-To: <78810@nixpkgs.nixlore.dev>
References: <78810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78810#issuecomment-606944353
X-GitHub-Login: happy-river
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> looks good, except we still need to ensure that the node package version follows semver (in case we're passing a git hash to the update script and not semver based tags)

You're right, I missed that one.  I'll see what I can do.
