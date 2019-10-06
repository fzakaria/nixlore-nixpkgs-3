From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] maintainers/scripts/update.nix: Add support for auto-commiting changes
Date: Sun, 06 Oct 2019 05:49:35 +0000
Message-ID: <59372.c538714456@nixpkgs.nixlore.dev>
In-Reply-To: <59372@nixpkgs.nixlore.dev>
References: <59372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59372#issuecomment-538714456
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When updating a single derivation the script still prepares `n` workstrees. It should at least limit the threads/worktrees to the number derivations being updated.
