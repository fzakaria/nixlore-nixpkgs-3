From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vimPlugins: add vim-sneak, unicode.vim, nvim-hs.vim, far.vim, vim-rsi
Date: Fri, 12 Apr 2019 08:22:00 +0000
Message-ID: <56503.r225952443@nixpkgs.nixlore.dev>
In-Reply-To: <56503@nixpkgs.nixlore.dev>
References: <56503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56503#pullrequestreview-225952443
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Would you mind adding the versions the individual plugins are initialized at to the commite (`init at 2019-xx-xx`)? I know its a bit of a nitpick, but its the way we usually do it and shouldn't be much effort with a `git rebase -i`.

While you're at it you could also add one more commit to update all the plugins to the latest versions, replacing  #59343.

Otherwise LGTM.
