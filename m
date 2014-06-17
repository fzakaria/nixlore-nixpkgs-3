From: "tailhook" <tailhook@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix vimPlugins
Date: Tue, 17 Jun 2014 15:43:15 +0000
Message-ID: <2984.c46324930@nixpkgs.nixlore.dev>
In-Reply-To: <2984@nixpkgs.nixlore.dev>
References: <2984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2984#issuecomment-46324930
X-GitHub-Login: tailhook
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes.
However, to enable you need to to add `set tsp+=...` as described in `vim-plugins/default.nix`. I believe this step may be fixed as well, but it may be ok to leave it as is.
