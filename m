From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] playerctl: 0.6.1 -> 2.0.1
Date: Thu, 20 Dec 2018 00:48:55 +0000
Message-ID: <52150.c448812125@nixpkgs.nixlore.dev>
In-Reply-To: <52150@nixpkgs.nixlore.dev>
References: <52150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52150#issuecomment-448812125
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I'm afraid that it's not that easy to do the upgrade in the `yabar` sources, also it's questionable when I'll have time to do that.
Until the you could do one the following things:

* supporting multiple versions of playerctl (unless there are security concerns)
* disabling playerctl support in `yabar` (by setting `PLAYERCTL=0` in the build
