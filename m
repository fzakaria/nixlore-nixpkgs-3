From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Atlassian modules fixes
Date: Thu, 09 Nov 2017 12:17:24 +0000
Message-ID: <31408.c343137624@nixpkgs.nixlore.dev>
In-Reply-To: <31408@nixpkgs.nixlore.dev>
References: <31408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31408#issuecomment-343137624
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@globin Have you merged using "rebase and merge" option? This does not leave the reference from the commit to the PR, which is often needed for context when reading git history. (I use https://github.com/grosser/git-whence to look up the PR that introduced a commit.) "Rebase and merge --no-ff" would be ideal for pretty and complete git log, but since its not available "Merge pull request" is the only sensible option.
