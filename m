From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows: build NixOS/Nixpkgs manuals
Date: Thu, 13 Aug 2020 09:17:08 +0000
Message-ID: <88488.c673364730@nixpkgs.nixlore.dev>
In-Reply-To: <88488@nixpkgs.nixlore.dev>
References: <88488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88488#issuecomment-673364730
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > [docs.github.com/en/actions/reference/events-that-trigger-workflows#issue_comment](https://docs.github.com/en/actions/reference/events-that-trigger-workflows#issue_comment)
> > This event will only trigger a workflow run if the workflow file is on the master or default branch.

Does it also use the execution context of master? That would be great because in that case we could use it for our cachix builds because the key would stay away from the users.
