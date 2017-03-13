From: "shanemikel" <shanemikel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] DUP: Add a script that "diffs" nix environment generations
Date: Mon, 13 Mar 2017 03:23:43 +0000
Message-ID: <23414.c286007210@nixpkgs.nixlore.dev>
In-Reply-To: <23414@nixpkgs.nixlore.dev>
References: <23414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23414#issuecomment-286007210
X-GitHub-Login: shanemikel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7 I don't know what happened to your comment, but I found it in my email...

I've changed the default parent to the newest one older than current.  I didn't use (child-1), rather I compute the most recent one based on what's actually still around.
