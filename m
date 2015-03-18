From: "robinbb" <robinbb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add the Sqitch app for database management
Date: Wed, 18 Mar 2015 20:18:19 +0000
Message-ID: <6817.c83151967@nixpkgs.nixlore.dev>
In-Reply-To: <6817@nixpkgs.nixlore.dev>
References: <6817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6817#issuecomment-83151967
X-GitHub-Login: robinbb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman perhaps you are looking at the diff between this branch and 'master' at the time that this PR was opened, instead of this branch and current 'master'. This branch does not add an AppSqitch module. That was done in an already-merged PR. Try examining with 'git diff -w master..a3a98d7'.
