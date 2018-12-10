From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] allow extending lib with an overlay
Date: Mon, 10 Dec 2018 11:58:03 +0000
Message-ID: <51797.c445791123@nixpkgs.nixlore.dev>
In-Reply-To: <51797@nixpkgs.nixlore.dev>
References: <51797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51797#issuecomment-445791123
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The way I use them will not lead to the configuration being evaluated twice

Yes, but taking this feature to its logical conclusion will require it. (Which may or may not be a problem)

> I had some other contributions lined up (outside Nix packages), but I am not going to bother,

How hard it is really depends on the change you're proposing. This one had a very unfortunate complexity because this code is used in many different situations. Most changes will not be like this, so I hope that this pull request will not stop you from contributing in the future.
