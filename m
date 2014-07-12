From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] my-env: Support for running command directly by load-env-xxx script
Date: Sat, 12 Jul 2014 22:22:09 +0000
Message-ID: <3254.c48825649@nixpkgs.nixlore.dev>
In-Reply-To: <3254@nixpkgs.nixlore.dev>
References: <3254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3254#issuecomment-48825649
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's the use of load-env-xxx now that we have nix-shell? Should we deprecate myEnvFun/load-env-xxx?

load-env-xxx => nix-shell -A xxx
load-env-xxx my-command => nix-shell -A xxx --command my-command

Otherwise, +1 for the changes.

Btw, don't leave out of the commit message the useful comments you have in the PR message! :-)
