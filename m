From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests: Wait for shell for twice as long (10m)
Date: Sat, 12 Jan 2019 16:50:01 +0000
Message-ID: <53828.c453762506@nixpkgs.nixlore.dev>
In-Reply-To: <53828@nixpkgs.nixlore.dev>
References: <53828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53828#issuecomment-453762506
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, forgot to link this:

 * https://github.com/NixOS/nixpkgs/pull/53827

That PR intends to add timing data to all tests, with an additional specific check for the "connecting" phase. This should help us find out where the hangup is.
