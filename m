From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: fix neovim on darwin (requires libmpack)
Date: Mon, 13 Jun 2016 18:56:42 +0000
Message-ID: <16214.c225674945@nixpkgs.nixlore.dev>
In-Reply-To: <16214@nixpkgs.nixlore.dev>
References: <16214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16214#issuecomment-225674945
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That should work you could also set "platforms.unix" but it has the same effect. I think we should probably wait to merge this for a little bit though because there's currently a huge backlog of darwin jobs queued:

http://hydra.nixos.org/queue_summary
