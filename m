From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fish: fix completions patch
Date: Thu, 20 Feb 2020 16:44:06 +0000
Message-ID: <80456.c589176404@nixpkgs.nixlore.dev>
In-Reply-To: <80456@nixpkgs.nixlore.dev>
References: <80456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80456#issuecomment-589176404
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you view the tree at that commit, you can see that this PR has not yet been incorporated: https://github.com/NixOS/nixpkgs/blob/e2b4abe3c8f2e09adfc6a52007841d1b96c89371/nixos/modules/programs/fish_completion-generator.patch.

This means that the commit fixing this is only present on the master branch, and is not on any channels yet. I don't use NixOS, so I cannot give you any other solution than to switch to master until this PR has found its way into `nixos-unstable`.
