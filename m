From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redshift: update 1.9.1 -> 1.10-git-20150222
Date: Mon, 20 Apr 2015 15:27:09 +0000
Message-ID: <6997.c94483523@nixpkgs.nixlore.dev>
In-Reply-To: <6997@nixpkgs.nixlore.dev>
References: <6997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6997#issuecomment-94483523
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I played with this and the problem seems to come from the fact that the new redshift-gtk wants `python > 3.2` with `pygtk`. AFAIK, these two do not work together in nixpkgs yet.
