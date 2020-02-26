From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update build phpPackages
Date: Wed, 26 Feb 2020 11:53:29 +0000
Message-ID: <75033.c591388339@nixpkgs.nixlore.dev>
In-Reply-To: <75033@nixpkgs.nixlore.dev>
References: <75033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75033#issuecomment-591388339
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with @etu that we should be solving a **known** problem when we increase closure size, not appeasing a warning which has no known issue.

I would also point out that **many** packages mention a missing `file` executable, so conceivable this is an "issue" (or non issue) with 1 or more build systems. If this is an actual problem which requires solving we should look to solve it tree wide.
