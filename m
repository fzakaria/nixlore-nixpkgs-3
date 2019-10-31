From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] itstool: Don't use Python 3 yet
Date: Thu, 31 Oct 2019 11:24:03 +0000
Message-ID: <72335.c548324842@nixpkgs.nixlore.dev>
In-Reply-To: <72335@nixpkgs.nixlore.dev>
References: <72335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72335#issuecomment-548324842
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@chkno The best choice is to be able to use python3 because that is what we're going for in 20.03.
I think going forward if we're going to try to switch things to python3 it's pretty easy to check on other distros to learn if they're carrying any patches and even read their threads. Because it's basically duplicated work, and most issues won't be nix specific.
