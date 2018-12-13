From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Spidermonkey cleanup
Date: Thu, 13 Dec 2018 16:05:53 +0000
Message-ID: <51942.c447023436@nixpkgs.nixlore.dev>
In-Reply-To: <51942@nixpkgs.nixlore.dev>
References: <51942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51942#issuecomment-447023436
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default should probably be 38 as 52 and 60 doesn't include a `js` binary (only eg. `js60`). This breaks at least `jsawk`. Alternatively we could add a symlink, but might be safer to just go with 38.
