From: "bricewge" <bricewge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tomb doesn't work with bash shell
Date: Tue, 02 Apr 2019 13:59:25 +0000
Message-ID: <57986.c479009155@nixpkgs.nixlore.dev>
In-Reply-To: <57986@nixpkgs.nixlore.dev>
References: <57986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57986#issuecomment-479009155
X-GitHub-Login: bricewge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think is still relevant any more, I have updated the PR with an install check which work.

So it seems that the issue only manifest itself when using `nix-shell`.
