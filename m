From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bfg-repo-cleaner: init -> 1.12.15
Date: Mon, 01 May 2017 19:15:59 +0000
Message-ID: <25396.c298406952@nixpkgs.nixlore.dev>
In-Reply-To: <25396@nixpkgs.nixlore.dev>
References: <25396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25396#issuecomment-298406952
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have a good solution; you could make a separate expression or put the work into purifying the sbt build, but for now I'd just leave your version in the same file as cregit's expression with a comment explaining what's up. I also posted a comment upstream on BFG asking them to merge the PR
