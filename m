From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyslurm: bump to unbreak
Date: Tue, 09 Jan 2018 15:48:16 +0000
Message-ID: <33640.c356323184@nixpkgs.nixlore.dev>
In-Reply-To: <33640@nixpkgs.nixlore.dev>
References: <33640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33640#issuecomment-356323184
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl Are you able to get the package tests working? It seems like you have to add `nose` to `checkInputs` and define `checkPhase = "cd ..; nose pyslurm-${src.rev}-src/tests"`but then the tests fail. I haven't used `pyslurm` or `slurm` before so maybe you have an idea.

We will also need this patch or a bump (of both packges) on master.
