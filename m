From: "mitchellh" <mitchellh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimUtils: customize accepts alternate {g}vimExecutable value
Date: Tue, 12 May 2020 22:35:24 +0000
Message-ID: <87639.c627635199@nixpkgs.nixlore.dev>
In-Reply-To: <87639@nixpkgs.nixlore.dev>
References: <87639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87639#issuecomment-627635199
X-GitHub-Login: mitchellh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm good with those suggestions of reusing the existing arguments in a smarter way. I think that has a bigger risk of breaking userspace if anyone out there is doing something wacky like `vimExecutableName = "something-else"` (which would've worked prior).
