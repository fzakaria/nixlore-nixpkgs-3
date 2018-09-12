From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: Fix update.py, add/update plugins
Date: Wed, 12 Sep 2018 05:20:44 +0000
Message-ID: <46496.c420515592@nixpkgs.nixlore.dev>
In-Reply-To: <46496@nixpkgs.nixlore.dev>
References: <46496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46496#issuecomment-420515592
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After running the `update.py` script, names of these(and some others) changed in `generated.nix`. I did not change `generated.nix` manually, however I did change the aliases in `default.nix` in order to account for the renaming.
