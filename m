From: "ryanartecona" <ryanartecona@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: elixir-1.0.5 doesn't work on OS X
Date: Sat, 05 Sep 2015 15:37:45 +0000
Message-ID: <9050.c137968178@nixpkgs.nixlore.dev>
In-Reply-To: <9050@nixpkgs.nixlore.dev>
References: <9050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9050#issuecomment-137968178
X-GitHub-Login: ryanartecona
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jkakar Turns out I just forgot to put the `"$@"` at the end of my fixed version, so no args were getting through :P 

Is what I mentioned above an acceptable fix? If so, I can submit a PR.
