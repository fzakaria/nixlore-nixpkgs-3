From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.buildLayeredImage: store all paths passed in final layer
Date: Thu, 30 Jan 2020 22:32:04 +0000
Message-ID: <78786.c580493366@nixpkgs.nixlore.dev>
In-Reply-To: <78786@nixpkgs.nixlore.dev>
References: <78786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78786#issuecomment-580493366
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, you are right, `ls ${hello} ${bash}` could do the job.

Actually, I was initially thinking on just creating these two files (because they don't have any dependencies)... but `coreutils` is actually needed to test their existence :/
