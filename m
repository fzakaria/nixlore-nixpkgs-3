From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starship: init at 0.10.1
Date: Sat, 17 Aug 2019 00:10:37 +0000
Message-ID: <66730.c522186051@nixpkgs.nixlore.dev>
In-Reply-To: <66730@nixpkgs.nixlore.dev>
References: <66730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66730#issuecomment-522186051
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another reason to keep your commits to a minimum is for reverting possible regressions, if you have 4 commits, then they would need to revert the 4, which may not be obvious depending on how you're viewing the history. However, if all of your changes are done in an atomic commit, then it's easy to revert or cherry-pick it.
