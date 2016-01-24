From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clean up abandoned branches of nixpkgs
Date: Sun, 24 Jan 2016 07:42:46 +0000
Message-ID: <12288.c174263581@nixpkgs.nixlore.dev>
In-Reply-To: <12288@nixpkgs.nixlore.dev>
References: <12288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12288#issuecomment-174263581
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, nice idea to do such merges. The hard part seems the actual decision that the branch contains nothing useful (anymore), but I agree most of the branches would better get either integrated or removed (in some way), instead of just lying around indefinitely.

> sifting through dead branches---especially if you are newcomer and don't realize something is irrelevant---is annoying.

Here it's at least good that github hides the stale branches by default. I'm personally using a git alias to show branches sorted by time. `br = for-each-ref --sort=committerdate refs/heads/ --format='%(committerdate:short)\t%(authorname)\t%(refname:short)'`
