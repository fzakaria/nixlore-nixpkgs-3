From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualgl: revert PR #49185
Date: Thu, 01 Nov 2018 20:47:13 +0000
Message-ID: <49611.c435181591@nixpkgs.nixlore.dev>
In-Reply-To: <49611@nixpkgs.nixlore.dev>
References: <49611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49611#issuecomment-435181591
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For 18.09 you don't backport the revert but  `git revert -e` the backported commit and push directly to 18.09 without a PR. But let me do that since I did the backport.
