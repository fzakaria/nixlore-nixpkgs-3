From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.git-interactive-rebase-tool: init
Date: Sun, 02 Feb 2020 07:36:40 +0000
Message-ID: <79078.c581107565@nixpkgs.nixlore.dev>
In-Reply-To: <79078@nixpkgs.nixlore.dev>
References: <79078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79078#issuecomment-581107565
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just realized that you built this without an enabled sandbox. Would you mind retrying with a sandbox  enabled (`nix-build --option sandbox true`).

In that case it's probably related the terminal and you should disable the tests as this means that those will break at least on Hydra and ofborg.
