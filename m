From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iTerm2: 2.1.4 -> 3.0.2 and refactoring
Date: Thu, 23 Jun 2016 15:39:25 +0000
Message-ID: <16459.c228091229@nixpkgs.nixlore.dev>
In-Reply-To: <16459@nixpkgs.nixlore.dev>
References: <16459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16459#issuecomment-228091229
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So this is using impure "xcodebuild". It's definitely better than just taking a binary blob but it would be nice if we could get "xcodebuild" as an input of this or else this will break in a sandbox. This is definitely untested ground and lots of other packages do it too (https://github.com/NixOS/nixpkgs/search?q=xcodebuild). But it's also definitely not kosher.
