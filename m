From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Merge nixpkgs-channels repo into nixpkgs
Date: Tue, 15 Oct 2019 12:55:15 +0000
Message-ID: <71176.c542196978@nixpkgs.nixlore.dev>
In-Reply-To: <71176@nixpkgs.nixlore.dev>
References: <71176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71176#issuecomment-542196978
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at branch protection, we can do a few nice things:

1. We could have the channel updater set a commit status, and require that status check for pushing. This makes it interesting to beable to look atGitHub's status check data to find all the channel bumps.
2. We can restrict who can push to the branch, limiting it to a person, team, or app.
