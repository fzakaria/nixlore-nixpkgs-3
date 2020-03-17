From: "sjfloat" <sjfloat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmidiarp: init at 0.6.5
Date: Tue, 17 Mar 2020 20:06:32 +0000
Message-ID: <82795.c600272186@nixpkgs.nixlore.dev>
In-Reply-To: <82795@nixpkgs.nixlore.dev>
References: <82795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82795#issuecomment-600272186
X-GitHub-Login: sjfloat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Try to replace the hash to all zeroes, and then rebuild. You should get the same good hash than in the error message.

Nice tip. `nix-prefetch-git` accepts a `--rev` argument, so I think I got the right one now. Note that I'm not getting an error message with either one building locally. But one of the @ofborg tests gave errors (though it passed everthing); this is what brought it to my attention.
