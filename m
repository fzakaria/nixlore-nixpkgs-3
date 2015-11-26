From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: reenable tests, allow override of configureFlags
Date: Thu, 26 Nov 2015 00:34:35 +0000
Message-ID: <11155.c159765835@nixpkgs.nixlore.dev>
In-Reply-To: <11155@nixpkgs.nixlore.dev>
References: <11155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11155#issuecomment-159765835
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you seen https://github.com/NixOS/nixpkgs/pull/11251? It's merged now, although personally I would prefer to compile these paths in -- after all traditional /usr/lib/zsh paths are already used so either we want to strip this impurity fully or add Nix-specific paths too. @pSub what do you think?
