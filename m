From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xonsh: 0.8.3 -> 0.8.12
Date: Sun, 07 Apr 2019 23:10:22 +0000
Message-ID: <58824.c480639621@nixpkgs.nixlore.dev>
In-Reply-To: <58824@nixpkgs.nixlore.dev>
References: <58824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58824#issuecomment-480639621
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't have a mac myself, but I was able to run some tests through travis

Thanks a lot for doing this! I don't own a mac either, I planned to test this in a virtualbox vm with osx today, but you were faster regarding a macos test :sweat_smile: 

The only thing I'm not sure about atm is whether or not to keep the tests in darwin or to disable those with `doCheck = !stdenv.isDarwin`.

@grahamc would you mind having a look at the ofborg errors for darwin? Do you think that this is related to ofborg's testing environment or should we entirely disable the tests on darwin for now? :)
