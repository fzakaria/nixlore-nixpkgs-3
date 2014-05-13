From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jenkins test fails
Date: Tue, 13 May 2014 14:14:59 +0000
Message-ID: <2308.c42960131@nixpkgs.nixlore.dev>
In-Reply-To: <2308@nixpkgs.nixlore.dev>
References: <2308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2308#issuecomment-42960131
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cool. I'll correct my integration test process. Thanks!
On May 13, 2014 2:10 AM, "Eelco Dolstra" notifications@github.com wrote:

> Yeah, if a VM test fails, it returns 0 but creates
> $out/nix-support/failed. This allows it to have a Hydra build result (the
> log) even when it fails.
> 
> —
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/issues/2308#issuecomment-42932976
> .
