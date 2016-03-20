From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] Use fix and extend function for all-packages.nix
Date: Sun, 20 Mar 2016 21:44:00 +0000
Message-ID: <14000.c199033851@nixpkgs.nixlore.dev>
In-Reply-To: <14000@nixpkgs.nixlore.dev>
References: <14000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14000#issuecomment-199033851
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Once we agree on the changes most of this should be squashed into bigger commits don't you think ?

I do not think there is much value in squashing the commits, as once merged we would have a single commit in nixpkgs.

This would also be bad if we ever want to bisect through the changes, since this might help us investigate the issue better.
