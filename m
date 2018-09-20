From: "samdroid-apps" <samdroid-apps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vim-tsx: init at 2017-03-16
Date: Thu, 20 Sep 2018 03:53:16 +0000
Message-ID: <46728.c423031757@nixpkgs.nixlore.dev>
In-Reply-To: <46728@nixpkgs.nixlore.dev>
References: <46728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46728#issuecomment-423031757
X-GitHub-Login: samdroid-apps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the required `nixpkgs.nix-prefetch-git` package wasn't included in the nix shell command.  I've added that and force pushed.

I think this fixes the issues and can now be merged :smile:
