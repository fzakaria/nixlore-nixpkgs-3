From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] slurm: 17.11.9-2 -> 18.08.0-1
Date: Mon, 03 Sep 2018 23:06:04 +0000
Message-ID: <45925.c418203444@nixpkgs.nixlore.dev>
In-Reply-To: <45925@nixpkgs.nixlore.dev>
References: <45925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45925#issuecomment-418203444
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that ```pyslurm``` pretending to not support new ```slurm``` versions is often for no reason. Looking at commits [1] I see no real ABI changes, but bumps of max version every time with no real change to the code. I wonder if we could just drop this check.

[1] https://github.com/PySlurm/pyslurm/commits/master
