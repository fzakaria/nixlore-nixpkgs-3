From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] fetchArchive: init
Date: Sun, 13 Jan 2019 17:37:52 +0000
Message-ID: <53879.c453849787@nixpkgs.nixlore.dev>
In-Reply-To: <53879@nixpkgs.nixlore.dev>
References: <53879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53879#issuecomment-453849787
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using SRI hashes will cause problems with NixOS upgrades, since `nixos-rebuild` uses the old daemon (which might not support SRI hashes) to do the build.
