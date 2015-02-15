From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-daemon: Sanity check maxJobs vs nrBuildUsers
Date: Sun, 15 Feb 2015 23:35:58 +0000
Message-ID: <6357.c74443881@nixpkgs.nixlore.dev>
In-Reply-To: <6357@nixpkgs.nixlore.dev>
References: <6357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6357#issuecomment-74443881
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The thing is, nixpkgs doesn't have many warnings at the moment, and this is a pretty limited use case. If you specify more build jobs than users, it will abort and tell you to adjust. Immediate feedback on a just-changed value and therefore no warning needed.
