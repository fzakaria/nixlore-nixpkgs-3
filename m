From: "commandodev" <commandodev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Haskell: Correct dependencies for hzk and haskakafka libraries
Date: Tue, 03 Feb 2015 21:08:33 +0000
Message-ID: <6123.c72735021@nixpkgs.nixlore.dev>
In-Reply-To: <6123@nixpkgs.nixlore.dev>
References: <6123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6123#issuecomment-72735021
X-GitHub-Login: commandodev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was assuming that these we're the correct edits to simulate what would happen next time the file was re-generated. For future reference, what's the best workflow to use here?
- Should I run the regeneration tool myself?
- Make the changes locally but not include in the commit?
- Change hackage-packages.nix to simulate the edits I made and then back them out after the file is regenerated?

What work flow do you guys use?

BTW, I'm really liking the new haskellng stuff, great work!
Cheers,
Ben
