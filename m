From: "joelmo" <joelmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-git: add a --dry-run flag
Date: Fri, 04 Mar 2016 16:36:54 +0000
Message-ID: <13563.c192346086@nixpkgs.nixlore.dev>
In-Reply-To: <13563@nixpkgs.nixlore.dev>
References: <13563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13563#issuecomment-192346086
X-GitHub-Login: joelmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will the dry-run flag really be useful for anything. I think the variable NIX_REMOTE=daemon needs to be set to be able to write. Maybe just set this variable for the special cases where nix-prefetch-git is needed in a nix-shell?
