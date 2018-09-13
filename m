From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.ncm2: init at 2018-09-03
Date: Thu, 13 Sep 2018 17:13:41 +0000
Message-ID: <46566.c421082814@nixpkgs.nixlore.dev>
In-Reply-To: <46566@nixpkgs.nixlore.dev>
References: <46566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46566#issuecomment-421082814
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice, I always wanted to try that. 

> Should we remove the old plugin?

Upstream repo https://github.com/roxma/nvim-completion-manager is archived and deprecated, but I guess it still works, and removing it may break existing configs. But then we need to remove it someday...  Hope we get a standard deprecation mechanism soon.
