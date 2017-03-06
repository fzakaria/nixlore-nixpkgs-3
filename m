From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services definitions on OS X
Date: Mon, 06 Mar 2017 14:10:07 +0000
Message-ID: <21252.c284405687@nixpkgs.nixlore.dev>
In-Reply-To: <21252@nixpkgs.nixlore.dev>
References: <21252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21252#issuecomment-284405687
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7 Sure you are right, but modules are the heavy-lifting way. I could not foresee that nix-darwin would be possible at that moment. However, i having a plist attribute which anybody can override would do the same all the launchd options, but this is the dirty way.
