From: "junjihashimoto" <junjihashimoto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix the error of making symlink in setupCompilerEnvironmentPhase.
Date: Tue, 05 May 2020 15:16:04 +0000
Message-ID: <84985.c624117030@nixpkgs.nixlore.dev>
In-Reply-To: <84985@nixpkgs.nixlore.dev>
References: <84985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84985#issuecomment-624117030
X-GitHub-Login: junjihashimoto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cdepillabout 
Thank you for your ping.
For now, I do not need this pr, because I fixed the library having the problem.
https://github.com/stites/pytorch-world/commit/aec46d9b1b418e2e3bbaa18901aecec6a670f0d4
Perhaps the problem may occur with other libraries too, so I think revertering the commit or merging this pr is helpfull.
