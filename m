From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] LanguageClient-neovim: 2018-09-07 -> 0.1.140
Date: Fri, 22 Feb 2019 14:03:08 +0000
Message-ID: <55857.c466406246@nixpkgs.nixlore.dev>
In-Reply-To: <55857@nixpkgs.nixlore.dev>
References: <55857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55857#issuecomment-466406246
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was not aware that the updater script requires all src attrs to contain a rev. I don't think this requirement makes sense for plugins defined in `overrides.nix`.
It would also help if `update.py` had a dry-run mode so it's easy to check if it's broken.
