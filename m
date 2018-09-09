From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: enable parallel building
Date: Sun, 09 Sep 2018 22:50:03 +0000
Message-ID: <46406.c419750815@nixpkgs.nixlore.dev>
In-Reply-To: <46406@nixpkgs.nixlore.dev>
References: <46406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46406#issuecomment-419750815
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But how are they supposed to fix it without seeing the error it produces?

I tried building this using 4 cores on a busy system following a suggestion in one of the previous discussions, but I still couldn't reproduce this. Same with 6 and 8 cores.

Can't we merge this and then revert as soon as hydra fails? We would get the failing log, at the very least.
