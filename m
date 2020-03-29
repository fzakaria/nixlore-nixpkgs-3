From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/tests: Leftover tasks towards unified Python integration tests
Date: Sun, 29 Mar 2020 12:18:59 +0000
Message-ID: <72828.c605627500@nixpkgs.nixlore.dev>
In-Reply-To: <72828@nixpkgs.nixlore.dev>
References: <72828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72828#issuecomment-605627500
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assume broken tests will be marked as broken (if they aren't already), and eventually removed.
I'm not sure if it makes sense to mechanically translate them to python - as we can't verify they still work

Currently working tests that are still in perl need to be changed to python, before we can remove the perl driver.
