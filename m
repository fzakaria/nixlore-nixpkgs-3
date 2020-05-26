From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update tensorflow-haskell dependencies.
Date: Tue, 26 May 2020 00:52:11 +0000
Message-ID: <88604.c633755951@nixpkgs.nixlore.dev>
In-Reply-To: <88604@nixpkgs.nixlore.dev>
References: <88604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88604#issuecomment-633755951
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I suggest just unbreaking it in configuration-tensorflow.nix

Yeah, that is probably the easiest thing to do right now.

Although, the better thing would be to actually get it on Hackage.  I guess it doesn't make sense to have packages on Hackage if they have dependencies that are not on Hackage.  Although I don't know why `tensorflow-mnist-input-data` isn't on Hackage in the first place.
