From: "roedals" <roedals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Touchpad broken in mysterious ways on 20.03
Date: Sun, 10 May 2020 06:04:55 +0000
Message-ID: <85707.c626278895@nixpkgs.nixlore.dev>
In-Reply-To: <85707@nixpkgs.nixlore.dev>
References: <85707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85707#issuecomment-626278895
X-GitHub-Login: roedals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there anything I can do here? Should I backport just the patch (which will require fixing the patch manually), or should I pick 2277a41? If I do the latter, should I only cherry-pick 2277a41, or all the way up to libinput-1.15.4?

Edit: [here](https://gist.github.com/jakobrs/6a36072a91b7bf52e666e67363974ad1) is a patch which at the very least compiles (and seems to work).
