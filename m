From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] urxvt_bidi: init at 2.15
Date: Fri, 04 Oct 2019 05:51:31 +0000
Message-ID: <70312.c538247968@nixpkgs.nixlore.dev>
In-Reply-To: <70312@nixpkgs.nixlore.dev>
References: <70312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70312#issuecomment-538247968
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TBH I wouldn't care much, it's just that it's a little bit nontrivial for this package to be added to the plugin's list because of the `perlDeps` which needs to have `urxvt_bidi` as well. I wanted to show for anyone who may read the definition of `rxvt_unicode-with-plugins` and that may want to specify his own plugins in his config, that this is needed.

Would you be satisfied if I would leave an appropriate comment instead?
