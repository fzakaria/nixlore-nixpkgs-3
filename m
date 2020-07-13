From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clean up branches
Date: Mon, 13 Jul 2020 12:49:24 +0000
Message-ID: <36755.c657540892@nixpkgs.nixlore.dev>
In-Reply-To: <36755@nixpkgs.nixlore.dev>
References: <36755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36755#issuecomment-657540892
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also contributes to triggering of https://github.com/NixOS/nix/issues/2147 in commitIdFromGitRepo since all the remote refs are included in .git/packed-refs, which is processed using `builtins.match`.
