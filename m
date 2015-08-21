From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bundler_HEAD: hash problems due to #8567
Date: Fri, 21 Aug 2015 07:26:10 +0000
Message-ID: <9005.c133314667@nixpkgs.nixlore.dev>
In-Reply-To: <9005@nixpkgs.nixlore.dev>
References: <9005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9005#issuecomment-133314667
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's broken again, giving hash `1p7kzhmicfljy9n7nq3qh6lvrsckiq76ddypf6s55gfh1l98z4k9` now. We really can't just change it in nixpkgs every week. We need to either fix bundler not to need `.git` or fix `leaveDotGit`.

I'm tempted to just mark it broken for now, but I suspect it wouldn't help too much.
