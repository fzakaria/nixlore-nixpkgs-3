From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibcLocales: cleaner environment handling
Date: Tue, 24 May 2016 11:09:26 +0000
Message-ID: <4320.c221237470@nixpkgs.nixlore.dev>
In-Reply-To: <4320@nixpkgs.nixlore.dev>
References: <4320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4320#issuecomment-221237470
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is now partially upstream: we have locales package only for Linux.

What is missing is the setupHook, I think it's a good addition save some typing on each package. I propose we make a separate commit to add that and remove redundant exports in packages.
