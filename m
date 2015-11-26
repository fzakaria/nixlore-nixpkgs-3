From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: reenable tests, allow override of configureFlags
Date: Thu, 26 Nov 2015 00:51:23 +0000
Message-ID: <11155.c159768752@nixpkgs.nixlore.dev>
In-Reply-To: <11155@nixpkgs.nixlore.dev>
References: <11155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11155#issuecomment-159768752
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, indeed, we won't be able to compile in paths with `$HOME` so @spwhitt solves this better I guess. Then what about going the other way fully and making `fpath` empty by default?

@calbrecht: your thoughts on this and @spwhitt's solution?
