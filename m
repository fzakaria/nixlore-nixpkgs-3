From: "acairncross" <acairncross@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [19.09] bepasty: add setuptools
Date: Wed, 16 Oct 2019 11:51:38 +0000
Message-ID: <71218.c542663036@nixpkgs.nixlore.dev>
In-Reply-To: <71218@nixpkgs.nixlore.dev>
References: <71218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71218#issuecomment-542663036
X-GitHub-Login: acairncross
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I see that needing `setuptools` at build time isn't the problem. What actual problem is there? Running `bin/bepasty-server` seems to give me the same results with or without this patch (I get an error from Python `AttributeError: 'NoneType' object has no attribute 'loader'`, but the server still seems to start up ok, in both cases).
