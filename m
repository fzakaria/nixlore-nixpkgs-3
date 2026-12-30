From: "VuiMuich" <VuiMuich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushell: 0.117.0 -> 0.118.0
Date: Wed, 30 Dec 2026 21:08:27 +0000
Message-ID: <609102.c8234722520@nixpkgs.nixlore.dev>
In-Reply-To: <609102@nixpkgs.nixlore.dev>
References: <609102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609102#issuecomment-8234722520
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230210827.jMuZpRXVpQSA4c48-z7SzEDQVijBdbUm878SVSR-qRQ@z>

> the `eval::eval_rendered_matches::*` tests work properly since [nushell/nushell#19045](https://github.com/nushell/nushell/pull/19045), could you remove them from `skippedTests` too?

Good catch, thank you!
I just ran `nix bulid .#nushell` from the worktree for confirmation, since I wanted to avoid the lengthy build of `nushelPlugins.polars` at this point.
But I can spin up a overnight `nixpkgs-review` build, later.
