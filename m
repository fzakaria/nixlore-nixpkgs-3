From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn2nix: successfully build packages with "@" and "/" in their name
Date: Mon, 18 Jun 2018 22:24:43 +0000
Message-ID: <41001.c398214695@nixpkgs.nixlore.dev>
In-Reply-To: <41001@nixpkgs.nixlore.dev>
References: <41001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41001#issuecomment-398214695
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

okay, this is not maintainable. We now have PRs submitted against nixpkgs and yarn2nix for the same code and it's starting to diverge.

All PRs should be submitted to upstream. Updates to nixpkgs should only happen in the form: updated yarn2nix from <upstream-commit-id>
