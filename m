From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: specify that *Flags are string lists
Date: Thu, 03 Sep 2015 14:43:20 +0000
Message-ID: <9607.c137471921@nixpkgs.nixlore.dev>
In-Reply-To: <9607@nixpkgs.nixlore.dev>
References: <9607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9607#issuecomment-137471921
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's just not true that it's a list, so I find this PR misleading. The truth in the docs should be: it's a string, but you can pass a list of strings and nix will automatically join it with spaces because of  `builtins.toString`.
