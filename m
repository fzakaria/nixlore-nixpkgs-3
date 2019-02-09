From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyslurm: remove version check
Date: Sat, 09 Feb 2019 01:12:52 +0000
Message-ID: <55455.c461998226@nixpkgs.nixlore.dev>
In-Reply-To: <55455@nixpkgs.nixlore.dev>
References: <55455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55455#issuecomment-461998226
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree this check is a pain and often useless, but why not just bump `slurm` and `pyslurm` atomically in PRs, as upstream intends?  NixPkgs is ideally suited to be able to do this without too much hassle.
