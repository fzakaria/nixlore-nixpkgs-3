From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unstable channel hasn't updated in 2 weeks
Date: Sun, 10 Jan 2016 16:52:19 +0000
Message-ID: <11865.c170369114@nixpkgs.nixlore.dev>
In-Reply-To: <11865@nixpkgs.nixlore.dev>
References: <11865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11865#issuecomment-170369114
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel fixed in 313fa2ebc69aa9b49055c6242ae6d4b78e9f0467.

@rickynils I've reverted ca0c46040649ab4a6d5d7bc838b393fdcbcae10c. since it's blocking a channel update. Sorry I couldn't find time to fix the issue, please open a PR and make sure one of the installer tests is passing.
