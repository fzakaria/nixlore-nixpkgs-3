From: "phunehehe" <phunehehe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] certbot: 0.6.0 -> 0.9.3
Date: Sat, 17 Dec 2016 09:18:53 +0000
Message-ID: <21174.c267752518@nixpkgs.nixlore.dev>
In-Reply-To: <21174@nixpkgs.nixlore.dev>
References: <21174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21174#issuecomment-267752518
X-GitHub-Login: phunehehe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It may be a bit premature to say this, but the fact that simp_le seems unmaintained is partly the reason I'm moving to certbot.

To fix this build I think the best way is to switch to a better maintained fork https://github.com/zenhack/simp_le. I just pushed a commit that does this. The package builds, but I'll leave the testing to some real user.
