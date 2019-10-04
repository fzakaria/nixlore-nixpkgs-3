From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] urxvt_bidi: init at 2.15
Date: Fri, 04 Oct 2019 08:13:27 +0000
Message-ID: <70312.c538294900@nixpkgs.nixlore.dev>
In-Reply-To: <70312@nixpkgs.nixlore.dev>
References: <70312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70312#issuecomment-538294900
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> TBH I wouldn't care much, it's just that it's a little bit nontrivial for this package to be added to the plugin's list because of the perlDeps which needs to have urxvt_bidi as well.

Yes, definitely: I intend to rewrite the plugin system to handle dependencies for this reason.

> Would you be satisfied if I would leave an appropriate comment instead?

No, you're right: It's better this way until there is a way for a plugin to export perl dependencies, not many people look at the source code anyway.
