From: "DieGoldeneEnte" <DieGoldeneEnte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvmPackages: 7.1.0 -> 9.0.1
Date: Mon, 13 Apr 2020 12:40:23 +0000
Message-ID: <85143.c612881988@nixpkgs.nixlore.dev>
In-Reply-To: <85143@nixpkgs.nixlore.dev>
References: <85143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85143#issuecomment-612881988
X-GitHub-Login: DieGoldeneEnte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7 I knew this is a big change for darwin, although I don't know the darwin specific packages. I intended to use this PR to pool the effort. I think it would be more useful if I close this PR and you open a [WIP] PR from your branch?
I would just split the change to coreclr and boost into two independent PRs and contribute fixes to your branch.
