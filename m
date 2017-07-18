From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When to rebase, and when not to?
Date: Tue, 18 Jul 2017 09:03:22 +0000
Message-ID: <27298.c316003178@nixpkgs.nixlore.dev>
In-Reply-To: <27298@nixpkgs.nixlore.dev>
References: <27298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27298#issuecomment-316003178
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As another datapoint, I keep a list of commits that are cherry-picked into a special branch which is created by branching off the relevant channel (stable for servers, unstable for workstations). Those special production branches are regenerated regularly. 

It's a very simple shell script but it does the trick.
