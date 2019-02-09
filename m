From: "giovtorres" <giovtorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyslurm: remove version check
Date: Sat, 09 Feb 2019 16:42:21 +0000
Message-ID: <55455.c462059362@nixpkgs.nixlore.dev>
In-Reply-To: <55455@nixpkgs.nixlore.dev>
References: <55455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55455#issuecomment-462059362
X-GitHub-Login: giovtorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has been on my backlog for a while.  I think it would be better to refactor the version check to instead check against MAJOR.MINOR version and ignore the check for the trailing .MICRO, which I concur has become unnecessary in the past couple Slurm releases.  Would this help with your packaging?
