From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/tests: Leftover tasks towards unified Python integration tests
Date: Sun, 15 Dec 2019 21:34:47 +0000
Message-ID: <72828.c565849194@nixpkgs.nixlore.dev>
In-Reply-To: <72828@nixpkgs.nixlore.dev>
References: <72828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72828#issuecomment-565849194
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj The size of the tests is rarely an issue once you have a set of search and replace regex's handy. You spend most of the time trying to figure out why tests do not work, mostly it seems because they didn't work to begin with, as is the case with `networking`.
