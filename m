From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Removing qt{4,5}SDK
Date: Thu, 20 Aug 2015 10:31:47 +0000
Message-ID: <9342.c132967863@nixpkgs.nixlore.dev>
In-Reply-To: <9342@nixpkgs.nixlore.dev>
References: <9342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9342#issuecomment-132967863
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess in Ubuntu, installing qtcreator and qt as separate packages will still allow qtcreator to be fully useable as a qt SDK, without further configuration? On NixOS, packages typically don't "find eachother" like that.

So what I'm asking for is just that we preserve (by whatever means) the ability to get a qt SDK without having to write nix expressions.
