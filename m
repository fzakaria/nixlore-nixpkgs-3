From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: 53 -> 54
Date: Wed, 26 Oct 2016 20:02:35 +0000
Message-ID: <19565.c256460721@nixpkgs.nixlore.dev>
In-Reply-To: <19565@nixpkgs.nixlore.dev>
References: <19565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19565#issuecomment-256460721
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EDIT: builds and run
EDIT2: huh, even though pepperflash is deactivated, it works in my build `You have version 23,0,0,162 installed`; doesn't show up in chrome://components/ though. What sorcery is this?

I rebased and squashed everything in https://github.com/NixOS/nixpkgs/compare/master...bendlas:chromium-54

if somebody wants to take care of pepperflash right now, you can do so on top of that branch, otherwise I recommend pushing this w/o pepperflash, for now.
