From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-daemon: Sanity check maxJobs vs nrBuildUsers
Date: Mon, 16 Feb 2015 10:50:53 +0000
Message-ID: <6357.c74490259@nixpkgs.nixlore.dev>
In-Reply-To: <6357@nixpkgs.nixlore.dev>
References: <6357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6357#issuecomment-74490259
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rather than checking, why don't we just create the necessary number of users?
