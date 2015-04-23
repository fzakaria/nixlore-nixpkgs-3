From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Added compton-git, the Git version of compton.
Date: Thu, 23 Apr 2015 19:11:55 +0000
Message-ID: <7507.c95688772@nixpkgs.nixlore.dev>
In-Reply-To: <7507@nixpkgs.nixlore.dev>
References: <7507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7507#issuecomment-95688772
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, just a heads up; The first command initiates an interactive session with the two latest commits from HEAD on your current branch. Squashing means that git calculates a new diff from the commits that are squashed together. The push force basically means that you overwrite the old history on the remote branch, since you've changed it locally, screwing with anybody that might have made a clone of the previous state.
