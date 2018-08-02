From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: fix darwin build on hydra
Date: Thu, 02 Aug 2018 08:56:20 +0000
Message-ID: <44181.c409856295@nixpkgs.nixlore.dev>
In-Reply-To: <44181@nixpkgs.nixlore.dev>
References: <44181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44181#issuecomment-409856295
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tbh I can’t say much about Darwin patches (no machine). But it looks like at least it builds on Darwin now. Adding a test might be a good idea.

Can you please add some comments to the bash code lines, explaining why the respective lines are needed? It seems to require some pretty arcane knowledge, so better document too much then too little.
Like basically everything in the comments here should go to the source code comments, otherwise it’s just lost information and time.

If you can, please shorten the lines a bit as well.
